From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flex: add symlink: lex -> flex
Date: Thu, 09 Jul 2015 14:28:51 +0000
Message-ID: <8722.patch.93c79d0e3419@nixpkgs.nixlore.dev>
In-Reply-To: <8722@nixpkgs.nixlore.dev>
References: <8722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8722/commits/93c79d0e3419600ebbb314b812608b2f17674b69
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/2.5.35.nix | 4 ++++
 pkgs/development/tools/parsing/flex/2.5.39.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/tools/parsing/flex/2.5.35.nix b/pkgs/development/tools/parsing/flex/2.5.35.nix
index 14209225bc61..340776421837 100644
--- a/pkgs/development/tools/parsing/flex/2.5.35.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.35.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation {
 
   propagatedNativeBuildInputs = [ m4 ];
 
+  postInstall = ''
+    (cd $out/bin; ln -s flex lex)
+  '';
+
   crossAttrs = {
     preConfigure = ''
       export ac_cv_func_malloc_0_nonnull=yes
diff --git a/pkgs/development/tools/parsing/flex/2.5.39.nix b/pkgs/development/tools/parsing/flex/2.5.39.nix
index 93d54803e7c7..8c5a22933d54 100644
--- a/pkgs/development/tools/parsing/flex/2.5.39.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.39.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation {
     sed -i Makefile -e 's/-no-undefined//;'
   '';
 
+  postInstall = ''
+    (cd $out/bin; ln -s flex lex)
+  '';
+    
   crossAttrs = {
     preConfigure = ''
       export ac_cv_func_malloc_0_nonnull=yes
