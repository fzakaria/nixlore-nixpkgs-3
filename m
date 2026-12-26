From: "Johan van Eck" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flood-for-transmission: 1.0.1 -> 2.0.0
Date: Sat, 26 Dec 2026 09:03:13 +0000
Message-ID: <607556.patch.f359e32b7fb0@nixpkgs.nixlore.dev>
In-Reply-To: <607556@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556/commits/f359e32b7fb0ca0db8c6f1bc49e8c866eb90b8f1
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226090313.sU6kdH0HmuvOVKsSWW7r5x6weLGBgi07vVZ4w2mgjwc@z>

Changelog: https://github.com/johman10/flood-for-transmission/releases/tag/v2.0.0
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index a58982ca8f5d..abdfd2976bed 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -8,23 +8,25 @@
 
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
 
+  env.VERSION = finalAttrs.src.tag;
+
   installPhase = ''
     runHook preInstall
 
-    cp -r public $out
+    cp -r dist $out
 
     runHook postInstall
   '';
