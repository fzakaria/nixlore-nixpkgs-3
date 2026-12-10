From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mautrix-signal: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:50 +0000
Message-ID: <600133.patch.7bb636d760f3@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/7bb636d760f3b30bb95279978abbacdbb64892de
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is now linked with -s -w like the other bridges, and the package gains an update script.
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 56 ++++++----------------
 1 file changed, 15 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index c7620fa88159..e18023faf1ae 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -1,59 +1,38 @@
 {
   lib,
   stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  olm,
+  mkMautrixBridge,
   libsignal-ffi,
   zlib,
-  versionCheckHook,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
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
   version = "26.11";
   tag = "v0.2611.0";
+  hash = "sha256-/Jr2cRjccNPmIXQQdI2Mt1izeSxTLkSTldSW/5W/9yo=";
+  vendorHash = "sha256-16OVFkboYzZM3RORAuskvCBRAA3lx1MFXNIddSqsuVY=";
 
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "signal";
-    inherit (finalAttrs) tag;
-    hash = "sha256-/Jr2cRjccNPmIXQQdI2Mt1izeSxTLkSTldSW/5W/9yo=";
-  };
+  inherit withGoolm;
 
-  buildInputs =
-    (lib.optional (!withGoolm) olm)
-    ++ (lib.optional withGoolm stdenv.cc.cc.lib)
-    ++ [
-      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
-      # see https://github.com/mautrix/signal/issues/401
-      libsignal-ffi
-      zlib
-    ];
-
-  tags = lib.optional withGoolm "goolm";
+  buildInputs = (lib.optional withGoolm stdenv.cc.cc.lib) ++ [
+    # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
+    # see https://github.com/mautrix/signal/issues/401
+    libsignal-ffi
+    zlib
+  ];
 
   env = lib.optionalAttrs withGoolm {
     CGO_LDFLAGS = toString [ cppStdLib ];
   };
 
-  vendorHash = "sha256-16OVFkboYzZM3RORAuskvCBRAA3lx1MFXNIddSqsuVY=";
-
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  doCheck = true;
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
@@ -67,11 +46,7 @@ buildGoModule (finalAttrs: {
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
@@ -80,6 +55,5 @@ buildGoModule (finalAttrs: {
       SchweGELBin
       logn
     ];
-    mainProgram = "mautrix-signal";
   };
 })
