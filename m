From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] mautrix-gvoice: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:56 +0000
Message-ID: <600133.patch.d9437084273a@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/d9437084273ab21f13bb3f80f1684e7abca8fdaa
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is now linked with -s -w like the other bridges, and the package gains an update script.
---
 pkgs/by-name/ma/mautrix-gvoice/package.nix | 40 ++++++----------------
 1 file changed, 10 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
index 241bf3917805..45e2088f3b97 100644
--- a/pkgs/by-name/ma/mautrix-gvoice/package.nix
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
@@ -1,46 +1,26 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-gvoice";
-  tag = "v0.2612.0";
   version = "26.12";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "gvoice";
-    tag = finalAttrs.tag;
-    hash = "sha256-ebPtplw438zx+KLCrg7WvU3BDYBoP7YjhJcDRgL8Fwc=";
-  };
-
+  tag = "v0.2612.0";
+  hash = "sha256-ebPtplw438zx+KLCrg7WvU3BDYBoP7YjhJcDRgL8Fwc=";
   vendorHash = "sha256-4xiw/jL6mSablGsqV14CPuLOP6vst/kxhbS80mLdrCU=";
 
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  doCheck = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
+  inherit withGoolm;
 
   meta = {
-    homepage = "https://github.com/mautrix/gvoice";
     description = "Matrix-Google Voice DM puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       logn
     ];
-    mainProgram = "mautrix-gvoice";
   };
-})
+}
