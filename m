From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] mautrix-slack: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:51 +0000
Message-ID: <600133.patch.e65cadb13a05@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/e65cadb13a05219fdcfb297c39b95ad21c75b290
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210025551.GdTBlZIAapzmUv5EZWctDYahPX-5mCSEgYgfJeHP7mM@z>

Drop passthru.tests.version, which duplicated the existing versionCheckHook.
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 18 ++------
 pkgs/by-name/ma/mautrix-slack/package.nix  | 54 ++++------------------
 2 files changed, 12 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index eea2be7ff9e1..aa89fec28be4 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   mkMautrixBridge,
   libsignal-ffi,
   zlib,
@@ -18,13 +17,8 @@ mkMautrixBridge (finalAttrs: {
   pname = "mautrix-signal";
   version = "26.12";
   tag = "v0.2612.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "signal";
-    inherit (finalAttrs) tag;
-    hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
-  };
+  hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
+  vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
 
   buildInputs = (lib.optional withGoolm stdenv.cc.cc.lib) ++ [
     # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
@@ -37,14 +31,8 @@ mkMautrixBridge (finalAttrs: {
     CGO_LDFLAGS = toString [ cppStdLib ];
   };
 
-  vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
-
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
   doCheck = true;
+  
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 05655aed0ecc..3a31898a4f95 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -1,35 +1,20 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  olm,
-  nix-update-script,
-  versionCheckHook,
-  testers,
-  mautrix-slack,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
-buildGoModule (finalAttrs: {
+
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-slack";
   version = "26.11";
   tag = "v0.2611.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "slack";
-    inherit (finalAttrs) tag;
-    hash = "sha256-g8Tx+dkK+OWqchw1laJC8lInhOQk0d17dr4hwZIAqVQ";
-  };
-
+  hash = "sha256-g8Tx+dkK+OWqchw1laJC8lInhOQk0d17dr4hwZIAqVQ";
   vendorHash = "sha256-1B4e4Ka+IYO1/d0GpGhR85hth3tnPCN7LVuWzyk/x9s=";
 
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
+  inherit withGoolm;
 
   # These tests call slackBlocksToMatrix with a context that has no user login,
   # but GetMentionedMessageURL unconditionally type-asserts it from the context.
@@ -37,35 +22,14 @@ buildGoModule (finalAttrs: {
   # https://github.com/mautrix/slack/blob/v0.2609.1/pkg/msgconv/blocks_test.go#L98
   checkFlags = [ "-skip=TestSlackBlocksToMatrixMessageMention" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-slack;
-      version = "v${finalAttrs.version}";
-    };
-  };
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Matrix-Slack puppeting bridge";
-    homepage = "https://github.com/mautrix/slack";
-    changelog = "https://github.com/mautrix/slack/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       BonusPlay
       logn
     ];
-    mainProgram = "mautrix-slack";
   };
 })
