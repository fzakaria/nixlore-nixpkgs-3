From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.pyqt5: 5.10 -> 5.10.1
Date: Wed, 28 Mar 2018 23:10:48 +0000
Message-ID: <38022.patch.81504a2466ec@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022/commits/81504a2466ec1e5100317c34cb4bdbc2a4af8d38
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 50cb8ceba913..08cbd03f2b59 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -6,7 +6,7 @@
 
 let
   pname = "PyQt";
-  version = "5.10";
+  version = "5.10.1";
 
   inherit (pythonPackages) buildPythonPackage python dbus-python sip;
 
@@ -25,7 +25,7 @@ in buildPythonPackage {
 
   src = fetchurl {
     url = "mirror://sourceforge/pyqt/PyQt5/PyQt-${version}/PyQt5_gpl-${version}.tar.gz";
-    sha256 = "0l2zy6b7bfjxmg4bb8yikg6i8iy2xdwmvk7knfmrzfpqbmkycbrl";
+    sha256 = "1vz9c4v0k8azk2b08swwybrshzw32x8djjpq13mf9v15x1qyjclr";
   };
 
   outputs = [ "out" "dev" ];
@@ -51,7 +51,7 @@ in buildPythonPackage {
       --replace 'install_dir=pydbusmoddir' "install_dir='$out/${python.sitePackages}/dbus/mainloop'" \
       --replace "ModuleMetadata(qmake_QT=['webkitwidgets'])" "ModuleMetadata(qmake_QT=['webkitwidgets', 'printsupport'])"
 
-    ${python.executable} configure.py  -w \
+    ${python.executable} configure.py -w \
       --confirm-license \
       --dbus=${dbus_libs.dev}/include/dbus-1.0 \
       --no-qml-plugin \
