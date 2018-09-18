From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arelle: fix build, use current python3
Date: Tue, 18 Sep 2018 20:20:25 +0000
Message-ID: <46862.patch.fe770b88b793@nixpkgs.nixlore.dev>
In-Reply-To: <46862@nixpkgs.nixlore.dev>
References: <46862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46862/commits/fe770b88b7936c13265e0d8e240aca9e5a9b35dc
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pinned to python34, build failed in dependency
python34Packages.pytest. Use python3(6) instead.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b995e561f2d..bd3f58b2d5e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15465,7 +15465,7 @@ with pkgs;
     inherit (vamp) vampSDK;
   };
 
-  inherit (python34Packages) arelle;
+  inherit (python3Packages) arelle;
 
   ario = callPackage ../applications/audio/ario { };
 
