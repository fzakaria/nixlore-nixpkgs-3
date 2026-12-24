From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: remove pnpm.nodejs-slim from disallowedRequisites
Date: Thu, 24 Dec 2026 13:54:07 +0000
Message-ID: <606928.patch.9d661538fca1@nixpkgs.nixlore.dev>
In-Reply-To: <606928@nixpkgs.nixlore.dev>
References: <606928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606928/commits/9d661538fca18170be9c17926f31b37acf2549dd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node defaults to the same version renovate uses now, so this broke the build.

Fixes: https://github.com/NixOS/nixpkgs/issues/606833
---
 pkgs/by-name/re/renovate/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index e1cddbd0afe2..f22044ef19e0 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -117,7 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
   disallowedRequisites = [
     python3
     pnpm
-    pnpm.nodejs-slim
   ];
 
   meta = {
