From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] txr: 302 -> 304
Date: Mon, 07 Dec 2026 21:51:01 +0000
Message-ID: <598962.patch.97ac0541a3d6@nixpkgs.nixlore.dev>
In-Reply-To: <598962@nixpkgs.nixlore.dev>
References: <598962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598962/commits/97ac0541a3d6c3f2865243897b1f465f4d19a262
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/tx/txr/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tx/txr/package.nix b/pkgs/by-name/tx/txr/package.nix
index 448a3cafdf62..312f91ff7281 100644
--- a/pkgs/by-name/tx/txr/package.nix
+++ b/pkgs/by-name/tx/txr/package.nix
@@ -4,15 +4,17 @@
   fetchurl,
   coreutils,
   libffi,
+  versionCheckHook,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "txr";
-  version = "302";
+  version = "304";
 
   src = fetchurl {
     url = "https://www.kylheku.com/cgit/txr/snapshot/txr-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-8N4BLtYiGOBJ0Jo5rmqTh1mNjqwSp8LX2dkGwnw271Q=";
+    hash = "sha256-OfrcdwUF6DFHAE+HfiSU0QgsuyyrwvZt6/gDeeT9g5o=";
   };
 
   buildInputs = [ libffi ];
@@ -21,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   checkTarget = "tests";
+  # the socket tests bind to loopback
+  __darwinAllowLocalNetworking = true;
 
   postPatch = ''
     substituteInPlace tests/017/realpath.tl --replace /usr/bin /bin
@@ -36,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
         "tests/018/chmod.tl"
         # - warning: unbound function crypt
         "tests/018/crypt.tl"
+        # - open-socket failed: 97/"Address family not supported by protocol"
+        #   (the test unconditionally uses AF_INET6 on Linux)
+        "tests/014/dgram-stream.tl"
       ];
     in
     ''
@@ -55,6 +62,14 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/vim-plugins/txr $out/share/nvim/site
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://www.kylheku.com/git/txr";
+    rev-prefix = "txr-";
+  };
+
   meta = {
     homepage = "https://nongnu.org/txr";
     description = "Original, New Programming Language for Convenient Data Munging";
@@ -70,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://www.kylheku.com/cgit/txr/tree/RELNOTES?h=txr-${finalAttrs.version}";
     license = lib.licenses.bsd2;
+    mainProgram = "txr";
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.all;
   };
