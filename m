From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sipp: 3.7.7 -> 3.8.0
Date: Mon, 07 Dec 2026 21:50:58 +0000
Message-ID: <598961.patch.52377a5103bd@nixpkgs.nixlore.dev>
In-Reply-To: <598961@nixpkgs.nixlore.dev>
References: <598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598961/commits/52377a5103bd89a685ea2ef055458377c74b6bb8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/si/sipp/package.nix | 37 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
index df20d58b44fb..b99ca056c324 100644
--- a/pkgs/by-name/si/sipp/package.nix
+++ b/pkgs/by-name/si/sipp/package.nix
@@ -7,39 +7,23 @@
   cmake,
   openssl,
   lksctp-tools,
-  fetchpatch,
+  pkg-config,
+  pugixml,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sipp";
-  version = "3.7.7";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "SIPp";
     repo = "sipp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1JKKD3rEddCzXrbNpbzvhFXlTlkTXlP7vmRXvlGzkgI=";
+    hash = "sha256-yxNoGAJnhDR1GvT941T/Z6xdbg2/cusHEpM2F9O6be0=";
   };
 
-  # TODO: Remove this patches once SIPP releases a version newer than 3.7.7.
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-90780.patch";
-      url = "https://github.com/SIPp/sipp/commit/8ddfb43359703e665041a955543e07f504f80232.patch";
-      hash = "sha256-MYzy6C5yOwEJ7lo+GDdfTRlJ1t4ABtnm7ha+gAwoARo=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-90779.patch";
-      url = "https://github.com/SIPp/sipp/commit/09916a92de768ab08056a78e4731f9edc3853e1c.patch";
-      hash = "sha256-MJe6SMT3yNzbep9/eC4ELCqxMKwe/v9ZkB4q/R0dpUg=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-90778.patch";
-      url = "https://github.com/SIPp/sipp/commit/d913c75c4ac55fe6d2b79c6dc23d8aa36dbc5283.patch";
-      hash = "sha256-SEufhy4qB8PTWVwr5TE783P0yWjZk2/jcBGlqtJIbXc=";
-    })
-  ];
-
   postPatch = ''
     echo '#define SIPP_VERSION VERSION' > include/version.h
     echo '#define VERSION "v${finalAttrs.version}"' >> include/version.h
@@ -58,18 +42,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   buildInputs = [
     ncurses
     libpcap
     openssl
+    pugixml
   ]
   ++ lib.optional (stdenv.hostPlatform.isLinux) lksctp-tools;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "http://sipp.sf.net";
     description = "SIPp testing tool";
+    changelog = "https://github.com/SIPp/sipp/blob/v${finalAttrs.version}/CHANGES.md";
     mainProgram = "sipp";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ kamadorueda ];
