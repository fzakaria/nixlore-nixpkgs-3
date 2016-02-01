From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: have Hydra build ghcjs packages
Date: Mon, 01 Feb 2016 02:23:27 +0000
Message-ID: <12739.patch.3509d24e0ec7@nixpkgs.nixlore.dev>
In-Reply-To: <12739@nixpkgs.nixlore.dev>
References: <12739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12739/commits/3509d24e0ec7974709d65dc591183bb809eb26e5
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index a555dcbf4fa3..b426a224fe0a 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -242,6 +242,7 @@ let
       };
 
       haskell.compiler = packagePlatforms pkgs.haskell.compiler;
+      haskell.packages.ghcjs = packagePlatforms pkgs.haskell.packages.ghcjs;
       haskellPackages = packagePlatforms pkgs.haskellPackages;
 
       rPackages = packagePlatforms pkgs.rPackages;
