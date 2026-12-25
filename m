From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] mautrix-zulip: fix update script
Date: Fri, 25 Dec 2026 01:03:02 +0000
Message-ID: <607095.patch.dc185dc01df1@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/dc185dc01df1a9f3cbc4ec12aff39f3049906f2f
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-zulip/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
index 390d9a34fda5..37760a6a02c6 100644
--- a/pkgs/by-name/ma/mautrix-zulip/package.nix
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -32,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   doCheck = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  # no updateScript until back on stable releases
 
   meta = {
     homepage = "https://github.com/mautrix/zulip";
