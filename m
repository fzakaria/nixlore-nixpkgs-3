From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] mautrix-whatsapp: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:52 +0000
Message-ID: <600133.patch.81506d8415c9@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/81506d8415c995fa329d12016bb4a458056de56a
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210025552.gf1kDj3GReAfXz3MGy31OL9DK8MDcIULsj2mpI3ZyeE@z>

The version is now checked with versionCheckHook instead of passthru.tests.version.
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 38 +++++---------------
 1 file changed, 8 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index f8e06b3b4c51..634f2e8a4d7b 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -1,43 +1,22 @@
 {
   lib,
-  nix-update-script,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  mautrix-whatsapp,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-whatsapp";
   version = "26.12";
   tag = "v0.2612.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "whatsapp";
-    inherit (finalAttrs) tag;
-    hash = "sha256-9876F5g9mVCOjRGOjGDE73aDvyhf3BoPBFOnKpjor5M=";
-  };
-
+  hash = "sha256-9876F5g9mVCOjRGOjGDE73aDvyhf3BoPBFOnKpjor5M=";
   vendorHash = "sha256-wKhwwUMlRWqz2snzlfqp2EwabQuus3ZhHpzIf3g2Mes=";
 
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
-      package = mautrix-whatsapp;
-      version = "v${finalAttrs.version}";
-    };
-  };
+  inherit withGoolm;
 
   meta = {
-    homepage = "https://github.com/mautrix/whatsapp";
     description = "Matrix-WhatsApp puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
@@ -47,6 +26,5 @@ buildGoModule (finalAttrs: {
       SchweGELBin
       logn
     ];
-    mainProgram = "mautrix-whatsapp";
   };
 })
