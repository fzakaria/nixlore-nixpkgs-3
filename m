From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level: build winePackages on Hydra
Date: Wed, 16 May 2018 23:07:54 +0000
Message-ID: <40620.patch.570b1e52c68c@nixpkgs.nixlore.dev>
In-Reply-To: <40620@nixpkgs.nixlore.dev>
References: <40620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40620/commits/570b1e52c68cf7e3e70dd653c38648af1eeb353d
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb7059212f4b..76ef39d5c6eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21209,7 +21209,7 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  winePackages = rec {
+  winePackages = recurseIntoAttrs rec {
     minimal = callPackage ../misc/emulators/wine {
       wineRelease = config.wine.release or "stable";
       wineBuild = config.wine.build or "wine32";
