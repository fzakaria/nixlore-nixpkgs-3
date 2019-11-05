From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openarena: Update link from oa_ded to openarena-server
Date: Tue, 05 Nov 2019 09:58:10 +0000
Message-ID: <72824.patch.a72fd4708ad1@nixpkgs.nixlore.dev>
In-Reply-To: <72824@nixpkgs.nixlore.dev>
References: <72824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72824/commits/a72fd4708ad13d1a21d2363f1838add15b7a4ed5
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/230fc22e610a975162cc1eaf23aa6bd641b51d3d was lost in https://github.com/NixOS/nixpkgs/pull/71122
---
 pkgs/games/openarena/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
index 1e839c46f0fe..d7e48eb36edd 100644
--- a/pkgs/games/openarena/default.nix
+++ b/pkgs/games/openarena/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
 
     makeWrapper "${gameDir}/openarena.${arch}" "$out/bin/openarena" \
       --prefix LD_LIBRARY_PATH : "${libPath}"
-    makeWrapper "${gameDir}/oa_ded.${arch}" "$out/bin/oa_ded"
+    makeWrapper "${gameDir}/oa_ded.${arch}" "$out/bin/openarena-server"
   '';
 
   meta = {
