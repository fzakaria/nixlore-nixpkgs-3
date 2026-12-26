From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novywave: use postPatch
Date: Sat, 26 Dec 2026 09:16:15 +0000
Message-ID: <607561.patch.381e30200b78@nixpkgs.nixlore.dev>
In-Reply-To: <607561@nixpkgs.nixlore.dev>
References: <607561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607561/commits/381e30200b783324ea3d379feb2766ee5dd0dc9c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the patch phase runs, for downstream overriding
---
 pkgs/by-name/no/novywave/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/novywave/package.nix b/pkgs/by-name/no/novywave/package.nix
index e6a050bfcde4..6c3f747e8699 100644
--- a/pkgs/by-name/no/novywave/package.nix
+++ b/pkgs/by-name/no/novywave/package.nix
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8TT+UMX1SklMf39GAjYb0oTh0hMXj/wbIv5CoS9oR5g=";
 
-  patchPhase = ''
+  postPatch = ''
     # disable to skip private key requirement
     substituteInPlace src-tauri/tauri.conf.json \
       --replace-fail \
