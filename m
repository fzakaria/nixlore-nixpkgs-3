From: "Johan van Eck" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flood-for-transmission: 1.0.1 -> 2.0.0
Date: Sat, 26 Dec 2026 09:03:13 +0000
Message-ID: <607556.patch.eecb02981169@nixpkgs.nixlore.dev>
In-Reply-To: <607556@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556/commits/eecb02981169d786c181c86f8d89136fa3c4a9bb
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226090313.jA2wGrKeClkjXZvGu-GRoj7S0PG6XP67upG9llVMXYk@z>

Changelog: https://github.com/johman10/flood-for-transmission/releases/tag/v2.0.0
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index a58982ca8f5d..9c584532bcec 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -8,23 +8,23 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flood-for-transmission";
-  version = "1.0.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c1K7ldraw9lzVtABz39B9569jHEuo6N3Iy8aCCfBOXE=";
+    hash = "sha256-OQm9w3XGQ5BfDf+nzUGTe7HkNXsk/5+k3aozZ/OxO3E=";
   };
 
-  npmDepsHash = "sha256-yD9VwnAqE+k2/Z60YdJD6F1f4Cn3fcROCTopDq+DUWU=";
+  npmDepsHash = "sha256-pAA29TRPRZ5u49q7JqG7VuMIDAxRMVXmQCI2ChRFLxI=";
 
   strictDeps = true;
 
   installPhase = ''
     runHook preInstall
 
-    cp -r public $out
+    cp -r dist $out
 
     runHook postInstall
   '';
