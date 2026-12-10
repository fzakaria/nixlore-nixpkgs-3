From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] mautrix-zulip: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:55 +0000
Message-ID: <600133.patch.4f486131859a@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/4f486131859af3b2c4cf0c3c2cfefecc711d6f81
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is now linked with -s -w like the other bridges, and the package gains an update script.
---
 pkgs/by-name/ma/mautrix-zulip/package.nix | 27 ++++++++++-------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
index 390d9a34fda5..b8d3a3af93d2 100644
--- a/pkgs/by-name/ma/mautrix-zulip/package.nix
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
@@ -1,17 +1,21 @@
 {
   lib,
-  buildGoModule,
   fetchFromGitHub,
+  mkMautrixBridge,
   nix-update-script,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-zulip";
   # mautrix-zulip hasn't seen releases since 2025, but there are important changes like
   # bumps to mautrix-go
   version = "25.11-unstable-2026-11-25";
-
-  __structuredAttrs = true;
+  # the latest release, reported by `--version`
+  tag = "v0.2511.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
@@ -22,25 +26,18 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-EFKKYdw6lz1wl1mzkYhCzIssN6gZZeErjSxIb2LArFU=";
 
-  ldflags = [
-    "-X"
-    "main.Tag=v0.2511.0"
-  ];
-
-  # will become the default at the next release, other bridges already use it
-  tags = [ "goolm" ];
+  inherit withGoolm;
 
-  doCheck = true;
+  # --version only reports the release, not the unstable version
+  doInstallCheck = false;
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
-    homepage = "https://github.com/mautrix/zulip";
     description = "Matrix-Zulip DM puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       logn
     ];
-    mainProgram = "mautrix-zulip";
   };
-})
+}
