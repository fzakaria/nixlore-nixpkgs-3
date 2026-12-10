From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] mautrix-signal: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:50 +0000
Message-ID: <600133.patch.488a1d269990@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/488a1d2699901e8ebc69b5e182ab9a2030e7f703
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is now linked with -s -w like the other bridges, and the package gains an update script.
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 39 ++++++++--------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 6d477e26dc1f..61fb351be3e4 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -1,46 +1,40 @@
 {
   lib,
   stdenv,
-  buildGoModule,
-  fetchFromGitHub,
+  mkMautrixBridge,
   libsignal-ffi,
   zlib,
-  versionCheckHook,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
 let
   cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
 in
-buildGoModule (finalAttrs: {
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-signal";
   version = "26.12";
   tag = "v0.2612.0";
+  hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
+  vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
 
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "signal";
-    inherit (finalAttrs) tag;
-    hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
-  };
+  inherit withGoolm;
 
-  buildInputs = [
-    stdenv.cc.cc.lib
+  buildInputs = (lib.optional withGoolm stdenv.cc.cc.lib) ++ [
     # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
     # see https://github.com/mautrix/signal/issues/401
     libsignal-ffi
     zlib
   ];
 
-  env.CGO_LDFLAGS = toString [ cppStdLib ];
-
-  vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
-
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
+  env = lib.optionalAttrs withGoolm {
+    CGO_LDFLAGS = toString [ cppStdLib ];
+  };
 
   doCheck = true;
+
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
@@ -50,11 +44,7 @@ buildGoModule (finalAttrs: {
     unset LD_LIBRARY_PATH
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
   meta = {
-    homepage = "https://github.com/mautrix/signal";
     description = "Matrix-Signal puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
@@ -63,6 +53,5 @@ buildGoModule (finalAttrs: {
       SchweGELBin
       logn
     ];
-    mainProgram = "mautrix-signal";
   };
 })
