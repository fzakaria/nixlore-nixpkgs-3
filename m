From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] stage.nix: turn all overlays into extensible attrsets and combine that way
Date: Thu, 29 Nov 2018 06:14:23 +0000
Message-ID: <51213.patch.48b20f339afe@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/48b20f339afe35395831ede8702bf5a0299545aa
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1d412a6582cd..62e0bdac3486 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -179,7 +179,7 @@ let
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
-  toFix = lib.foldl' (lib.flip lib.extends) (self: {}) ([
+  toFix = map lib.overrides.makeExtensibleAttrset ([
     stdenvBootstappingAndPlatforms
     platformCompat
     stdenvAdapters
@@ -194,4 +194,4 @@ let
 
 in
   # Return the complete set of packages.
-  lib.fix toFix
+  lib.monoid.fold lib.monoid.extensibleAttrset toFix
