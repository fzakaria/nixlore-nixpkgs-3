From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Improve packaging of xbrightness
Date: Fri, 16 Jan 2015 06:11:28 +0000
Message-ID: <5801.patch.11e3503f1039@nixpkgs.nixlore.dev>
In-Reply-To: <5801@nixpkgs.nixlore.dev>
References: <5801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5801/commits/11e3503f1039f6c28a03d512aaa68979af4a6bce
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xbrightness/builder.sh  | 16 ----------------
 pkgs/tools/X11/xbrightness/default.nix |  8 +++++++-
 2 files changed, 7 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/tools/X11/xbrightness/builder.sh

diff --git a/pkgs/tools/X11/xbrightness/builder.sh b/pkgs/tools/X11/xbrightness/builder.sh
deleted file mode 100644
index f40ea0029912..000000000000
--- a/pkgs/tools/X11/xbrightness/builder.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-source $stdenv/setup
-
-configurePhase() {
-    xmkmf
-}
-
-buildPhase() {
-    make $makeFlags
-}
-
-installPhase() {
-    make install BINDIR=$out/bin
-    make install.man MANPATH=$out/share/man
-}
-
-genericBuild
diff --git a/pkgs/tools/X11/xbrightness/default.nix b/pkgs/tools/X11/xbrightness/default.nix
index 9701a759656a..9b7094cb1c74 100644
--- a/pkgs/tools/X11/xbrightness/default.nix
+++ b/pkgs/tools/X11/xbrightness/default.nix
@@ -3,7 +3,6 @@
 stdenv.mkDerivation {
 
   name = "xbrightness-0.3-mika-akk";
-  builder = ./builder.sh;
   src = fetchurl {
     url = http://shallowsky.com/software/xbrightness/xbrightness-0.3-mika-akk.tar.gz;
     sha256 = "2564dbd393544657cdabe4cbf535d9cfb9abe8edddb1b8cdb1ed4d12f358626e";
@@ -19,6 +18,13 @@ stdenv.mkDerivation {
     xlibs.libXxf86vm
   ];
 
+  configurePhase = "xmkmf";
+
+  installPhase = ''
+    make install BINDIR=$out/bin
+    make install.man MANPATH=$out/share/man
+  '';
+
   meta = {
     description = "X11 brigthness and gamma software control";
     homepage = http://shallowsky.com/software;
