From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.pyudev: 0.16.1 -> 0.20.0
Date: Sat, 18 Jun 2016 17:06:14 +0000
Message-ID: <16313.patch.1a81b8623ee6@nixpkgs.nixlore.dev>
In-Reply-To: <16313@nixpkgs.nixlore.dev>
References: <16313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16313/commits/1a81b8623ee65cebf1277365475f2ffb9bb88627
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5286ee52a268..7609662422f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18505,20 +18505,22 @@ in modules // {
 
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
-        s|CDLL([^,]*|CDLL("${pkgs.libudev.out}/lib/libudev.so.1"|p; d
-      }' pyudev/_libudev.py
+      substituteInPlace src/pyudev/_ctypeslib/libudev.py --replace \
+        "find_library('udev')" "'${pkgs.systemd}/lib/libudev.so'"
     '';
 
-    propagatedBuildInputs = with self; [ pkgs.udev ];
+    propagatedBuildInputs = with self; [ pkgs.udev six ];
+    buildInputs = with self; [ mock pyside pytest hypothesis docutils]; # required for tests
+
+    doCheck = false; # requires gccxml and a better udev hack
 
     meta = {
       homepage = "http://pyudev.readthedocs.org/";
