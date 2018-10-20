From: "Tomas Hlavaty" <tom@logand.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sbcl: include sources
Date: Sat, 20 Oct 2018 23:25:43 +0000
Message-ID: <48763.patch.d1a9baaef3bc@nixpkgs.nixlore.dev>
In-Reply-To: <48763@nixpkgs.nixlore.dev>
References: <48763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48763/commits/d1a9baaef3bcbcf3892b5fa54055ae4f81e675bf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index cddaed3764bc..9cb6d58be16c 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -87,6 +87,15 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     INSTALL_ROOT=$out sh install.sh
+  ''
+  + stdenv.lib.optionalString (!purgeNixReferences) ''
+    cp -r src $out/lib/sbcl
+    cp -r contrib $out/lib/sbcl
+    cat >$out/lib/sbcl/sbclrc <<EOF
+     (setf (logical-pathname-translations "SYS")
+       '(("SYS:SRC;**;*.*.*" #P"$out/lib/sbcl/src/**/*.*")
+         ("SYS:CONTRIB;**;*.*.*" #P"$out/lib/sbcl/contrib/**/*.*")))
+    EOF
   '';
 
   # Specifying $SBCL_HOME is only truly needed with `purgeNixReferences = true`.
