From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] svix-cli: use finalAttrs
Date: Sun, 11 Jan 2026 05:17:24 +0000
Message-ID: <478929.patch.3c9f9027af62@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/3c9f9027af62407de074127b57d18162a231ce52
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svix-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
index c398e7b2852d..19dd888805d5 100644
--- a/pkgs/by-name/sv/svix-cli/package.nix
+++ b/pkgs/by-name/sv/svix-cli/package.nix
@@ -6,18 +6,18 @@
   aws-lc,
   cacert,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "svix-cli";
   version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "svix";
     repo = "svix-webhooks";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-uMqutf42/clBgDKb67FnSlyexH3SAe7rE1MJAKkZWZg=";
   };
 
-  sourceRoot = "${src.name}/svix-cli";
+  sourceRoot = "${finalAttrs.src.name}/svix-cli";
 
   cargoHash = "sha256-hDRHsKMAs/5+giGJZcbgeHY2gnA8NoZZKFCcbHmz++4=";
 
@@ -37,8 +37,8 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "svix";
     description = "CLI for interacting with the Svix API";
     homepage = "https://github.com/svix/svix-webhooks";
-    changelog = "https://github.com/svix/svix-webhooks/releases/tag/v${version}";
+    changelog = "https://github.com/svix/svix-webhooks/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ techknowlogick ];
   };
-}
+})
