#!/bin/bash
set -e

echo "[+] Install tools untuk build RPM..."
dnf install -y rpm-build rpmdevtools

echo "[+] Setup tree RPM..."
rpmdev-setuptree

SPEC=~/rpmbuild/SPECS/python3-dataclasses.spec

echo "[+] Membuat spec file dummy: $SPEC"
cat > $SPEC << 'EOF'
Name:           python3-dataclasses
Version:        0.8
Release:        1%{?dist}
Summary:        Dummy package for dataclasses (built-in with Python >=3.7)

License:        Public Domain
BuildArch:      noarch

%description
This is a dummy package because dataclasses is built-in with Python >=3.7.
It only exists to satisfy RPM dependencies.

%files
EOF

echo "[+] Build RPM dummy..."
rpmbuild -bb $SPEC

RPMFILE=$(find ~/rpmbuild/RPMS/noarch -name "python3-dataclasses-*.noarch.rpm" | head -n1)

echo "[+] Install RPM dummy: $RPMFILE"
rpm -ivh "$RPMFILE"

echo "[+] Selesai. Sekarang Anda bisa install virtnbdbackup:"
echo "    dnf install dist/virtnbdbackup-*.noarch.rpm"