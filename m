From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] mautrix-meta: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:49 +0000
Message-ID: <600133.patch.ced3094fac9f@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/ced3094fac9f364c1f3fc575516803c06b225920
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is now checked with versionCheckHook instead of passthru.tests.version.
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 53 +++++++-----------------
 1 file changed, 15 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 9c570e1d47c3..0990a11c9eeb 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -1,57 +1,35 @@
 {
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
   lib,
+  mkMautrixBridge,
   nixosTests,
-  testers,
-  mautrix-meta,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-meta";
   version = "26.12";
   tag = "v0.2612.0";
+  hash = "sha256-r3kwDCEwifBGK6xSdthK3o7eTMS5OLgBqGpFvkCYWDQ=";
+  vendorHash = "sha256-sootqoQ0F6TjYnWYbXws2Nu6puCTA31oEtBN8F7lkQ8=";
+
+  inherit withGoolm;
 
   subPackages = [
     "cmd/mautrix-meta"
     "cmd/mautrix-instagram"
   ];
 
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "meta";
-    inherit (finalAttrs) tag;
-    hash = "sha256-r3kwDCEwifBGK6xSdthK3o7eTMS5OLgBqGpFvkCYWDQ=";
-  };
-
-  vendorHash = "sha256-4pUN3cR837PAkehP1OKivibrnfGaD3q/MG9KGgM/mPU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  passthru = {
-    tests = {
-      inherit (nixosTests)
-        mautrix-meta-postgres
-        mautrix-meta-sqlite
-        ;
-
-      version = testers.testVersion {
-        package = mautrix-meta;
-        version = "v${finalAttrs.version}";
-      };
-    };
-
-    updateScript = nix-update-script { };
+  passthru.tests = {
+    inherit (nixosTests)
+      mautrix-meta-postgres
+      mautrix-meta-sqlite
+      ;
   };
 
   meta = {
-    homepage = "https://github.com/mautrix/meta";
     description = "Matrix-Meta puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
@@ -59,6 +37,5 @@ buildGoModule (finalAttrs: {
       sumnerevans
       logn
     ];
-    mainProgram = "mautrix-meta";
   };
 })
