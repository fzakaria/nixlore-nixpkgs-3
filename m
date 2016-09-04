From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pygtk: fix broken symlink
Date: Sun, 04 Sep 2016 07:46:26 +0000
Message-ID: <18280.patch.3ab7bfeb30f3@nixpkgs.nixlore.dev>
In-Reply-To: <18280@nixpkgs.nixlore.dev>
References: <18280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18280/commits/3ab7bfeb30f3edc86a5063c06a64386234f2cf75
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

${pygobject.name} now contains a python2- prefix resulting
in a broken symlink. this breaks pygtk and every depending application
---
 pkgs/development/python-modules/pygobject/default.nix | 5 +++--
 pkgs/development/python-modules/pygtk/default.nix     | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
index 0bbe4ffb3c21..6723ba6b6a58 100644
--- a/pkgs/development/python-modules/pygobject/default.nix
+++ b/pkgs/development/python-modules/pygobject/default.nix
@@ -1,8 +1,9 @@
 { stdenv, fetchurl, python, mkPythonDerivation, pkgconfig, glib }:
 
 mkPythonDerivation rec {
-  name = "pygobject-2.28.6";
-  
+  name = "pygobject-${version}";
+  version = "2.28.6";
+
   src = fetchurl {
     url = "mirror://gnome/sources/pygobject/2.28/${name}.tar.xz";
     sha256 = "1f5dfxjnil2glfwxnqr14d2cjfbkghsbsn8n04js2c2icr7iv2pv";
diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
index 60aa65323d74..5354d9750f41 100644
--- a/pkgs/development/python-modules/pygtk/default.nix
+++ b/pkgs/development/python-modules/pygtk/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   postInstall = ''
     rm $out/bin/pygtk-codegen-2.0
     ln -s ${pygobject}/bin/pygobject-codegen-2.0  $out/bin/pygtk-codegen-2.0
-    ln -s ${pygobject}/lib/${python.libPrefix}/site-packages/${pygobject.name}.pth \
+    ln -s ${pygobject}/lib/${python.libPrefix}/site-packages/pygobject-${pygobject.version}.pth \
                   $out/lib/${python.libPrefix}/site-packages/${name}.pth
   '';
 }
