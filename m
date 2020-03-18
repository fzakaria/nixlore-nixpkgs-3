From: "Robert Kreuzer" <robert.kreuzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] icepeak: use haskell.lib.justStaticExecutables
Date: Wed, 18 Mar 2020 12:43:53 +0000
Message-ID: <82849.patch.9b931dc86a59@nixpkgs.nixlore.dev>
In-Reply-To: <82849@nixpkgs.nixlore.dev>
References: <82849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82849/commits/9b931dc86a593f8757b1716e1285699ff4853f18
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, add myself to the maintainers section for Haskell modules coming
from Hackage.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 ++
 pkgs/top-level/all-packages.nix                                 | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index d03c6ae19f9c..14408cfe2c6c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2476,6 +2476,8 @@ package-maintainers:
     - purescript
     - spago
     - termonad
+  rkrzr:
+    - icepeak
 
 unsupported-platforms:
   alsa-mixer:                                   [ x86_64-darwin ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b1d39324010..901313d8e632 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4175,7 +4175,7 @@ in
 
   icecast = callPackage ../servers/icecast { };
 
-  icepeak = haskellPackages.icepeak;
+  icepeak = haskell.lib.justStaticExecutables haskellPackages.icepeak;
 
   iceshelf = callPackage ../tools/backup/iceshelf { };
 
