From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/release.nix: Move forAllSystems to release-lib
Date: Thu, 11 Jan 2018 15:38:16 +0000
Message-ID: <33749.patch.b3c50ec1e9a3@nixpkgs.nixlore.dev>
In-Reply-To: <33749@nixpkgs.nixlore.dev>
References: <33749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33749/commits/b3c50ec1e9a3e2a4f356c4eaed46450b73f52dba
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a similar forTheseSystems in release-lib, so be more
consistent.
---
 nixos/release.nix              | 3 +--
 pkgs/top-level/release-lib.nix | 1 +
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 33916243e97b..9a25b9a1919a 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -3,6 +3,7 @@
 , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 }:
 
+with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
 with import ../lib;
 
 let
@@ -11,8 +12,6 @@ let
   versionSuffix =
     (if stableBranch then "." else "pre") + "${toString nixpkgs.revCount}.${nixpkgs.shortRev}";
 
-  forAllSystems = genAttrs supportedSystems;
-
   importTest = fn: args: system: import fn ({
     inherit system;
   } // args);
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index a56df53d27ef..87fb00a9682d 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -58,6 +58,7 @@ rec {
      interested in the result of cross building a package. */
   crossMaintainers = [ maintainers.viric ];
 
+  forAllSystems = genAttrs supportedSystems;
   forTheseSystems = systems: f:
     genAttrs (filter (x: elem x supportedSystems) systems) f;
 
