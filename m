From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python.imread: init at 0.5.1
Date: Sat, 12 Dec 2015 22:33:13 +0000
Message-ID: <11670.patch.99a634998ac5@nixpkgs.nixlore.dev>
In-Reply-To: <11670@nixpkgs.nixlore.dev>
References: <11670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11670/commits/99a634998ac549dcb0b296bc94021705dcd63555
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a package to read image files into numpy arrays.
---
 lib/maintainers.nix                |  1 +
 pkgs/top-level/python-packages.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 596b8a49a10d..c78a3e61a98b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -174,6 +174,7 @@
   lsix = "Lancelot SIX <lsix@lancelotsix.com>";
   ludo = "Ludovic Courtès <ludo@gnu.org>";
   lukego = "Luke Gorrie <luke@snabb.co>";
+  luispedro = "Luis Pedro Coelho <luis@luispedro.org>";
   lw = "Sergey Sofeychuk <lw@fmap.me>";
   madjar = "Georges Dubus <georges.dubus@compiletoi.net>";
   magnetophon = "Bart Brouns <bart@magnetophon.nl>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f76a13d6f51..bce25540f130 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4940,6 +4940,35 @@ in modules // {
     };
   };
 
+  imread = buildPythonPackage rec {
+    name = "python-imread-${version}";
+    version = "0.5.1";
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/luispedro/imread/archive/release-${version}.tar.gz";
+      sha256 = "12d7ba3523ba50d67d526e9797e041021dd9cd4acf9567a9bf73c8ae0b689d4a";
+    };
+
+    buildInputs = with self; [
+            nose
+          ];
+    propagatedBuildInputs = with self; [
+            numpy
+            pkgs.libjpeg
+            pkgs.libpng
+            pkgs.libtiff
+            pkgs.libwebp
+          ];
+
+    meta = with stdenv.lib; {
+      description = "Python package to load images as numpy arrays";
+      homepage = https://readthedocs.org/projects/imread/;
+      maintainers = with maintainers; [ luispedro ];
+      license = licenses.mit;
+      platforms = platforms.linux;
+    };
+  };
+
   itsdangerous = buildPythonPackage rec {
     name = "itsdangerous-0.24";
 
