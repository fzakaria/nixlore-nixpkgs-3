From: "Socat" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/dr/driftmusic/package.nix
Date: Sat, 26 Dec 2026 16:05:18 +0000
Message-ID: <607686.patch.d817e493a20d@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686/commits/d817e493a20d05983b9f6afd7a277e6ec1f6ef73
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: poz <poz@poz.pet>
---
 pkgs/by-name/dr/driftmusic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
index 26eacd5ba7ed..183bb53c4fc7 100644
--- a/pkgs/by-name/dr/driftmusic/package.nix
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -48,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish <($out/bin/drift --completions fish) \
       --powershell <($out/bin/drift --completions powershell)
   '';
+  
+  dontUseCargoParallelTests = true;
 
   meta = {
     description = "Music streaming client for YouTube Music with Vim keybinds";
