From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pyudev: 0.16.1 -> 0.20.0
Date: Thu, 09 Mar 2017 12:50:35 +0000
Message-ID: <23664.patch.3051dafeb6b0@nixpkgs.nixlore.dev>
In-Reply-To: <23664@nixpkgs.nixlore.dev>
References: <23664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23664/commits/3051dafeb6b0e960b520103cf9bfc5673fe4744f
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c248e4c77840..ae004f669471 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21202,20 +21202,19 @@ in {
 
   pyudev = buildPythonPackage rec {
     name = "pyudev-${version}";
-    version = "0.16.1";
+    version = "0.20.0";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pyudev/${name}.tar.gz";
-      sha256 = "765d1c14bd9bd031f64e2612225621984cb2bbb8cbc0c03538bcc4c735ff1c95";
+      sha256 = "0al4cpg0m8n7cd06w94x3cx8mxaqg08bfv4r6a3pkgqxc74mpn0l";
     };
 
     postPatch = ''
-      sed -i -e '/udev_library_name/,/^ *libudev/ {
-        s|CDLL([^,]*|CDLL("${pkgs.systemd.lib}/lib/libudev.so.1"|p; d
-      }' pyudev/_libudev.py
+      substituteInPlace src/pyudev/_ctypeslib/libudev.py \
+        --replace "find_library('udev')" "'${pkgs.systemd.lib}/lib/libudev.so'"
     '';
 
-    propagatedBuildInputs = with self; [ pkgs.systemd ];
+    propagatedBuildInputs = with self; [ pkgs.systemd six ];
 
     meta = {
       homepage = "http://pyudev.readthedocs.org/";
