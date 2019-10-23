From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Wed, 23 Oct 2019 09:23:53 +0000
Message-ID: <71791.patch.5c9ab09ded5f@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791/commits/5c9ab09ded5fc79b464bac157f865f0f2d0e85ee
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously calling release-lib for only x86_64-darwin like:

  import ./release-lib.nix {
    supportedSystems = [ "x86_64-darwin" ];
  }

would still cause the packageSet to be evaluated for
x86_64-linux. This is annoying if you are evaluating this on
x86_64-darwin and your packageSet uses Import From Derivation to
produce a jobset. In that case you need to have a x86_64-linux build
machine configured in order to finish the evaluation.

This commit initializes `pkgs` for the currentSystem such that all IFD
derivations are build for the current system.
---
 nixos/release.nix                 | 5 ++++-
 pkgs/top-level/release-cross.nix  | 5 ++++-
 pkgs/top-level/release-lib.nix    | 4 +++-
 pkgs/top-level/release-python.nix | 5 ++++-
 pkgs/top-level/release-small.nix  | 5 ++++-
 pkgs/top-level/release.nix        | 5 ++++-
 6 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index f40b5fa9bd7f..1d4827ef27a5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -6,7 +6,10 @@ with import ../lib;
 , configuration ? {}
 }:
 
-with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
+with import ../pkgs/top-level/release-lib.nix {
+  inherit supportedSystems;
+  system = "x86_64-linux";
+};
 
 let
 
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 003fb9c4fff9..5ab14fcb6f0a 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -7,7 +7,10 @@
   scrubJobs ? true
 }:
 
-with import ./release-lib.nix { inherit supportedSystems scrubJobs; };
+with import ./release-lib.nix {
+  inherit supportedSystems scrubJobs;
+  system = "x86_64-linux";
+};
 
 let
   nativePlatforms = all;
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 7e7cac95b9c5..d5eb375af891 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -3,6 +3,8 @@
 , scrubJobs ? true
 , # Attributes passed to nixpkgs. Don't build packages marked as unfree.
   nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }
+  # System used to evaluate the initial pkgs set.
+, system ? builtins.currentSystem
 }:
 
 let
@@ -11,7 +13,7 @@ in with lib;
 
 rec {
 
-  pkgs = packageSet (lib.recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
+  pkgs = packageSet (lib.recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);
   inherit lib;
 
 
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 8b7240e21a33..6ca39a1258a3 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -7,7 +7,10 @@
   supportedSystems ? [ "x86_64-linux" ]
 }:
 
-with import ./release-lib.nix {inherit supportedSystems; };
+with import ./release-lib.nix {
+  inherit supportedSystems;
+  system = "x86_64-linux";
+};
 with lib;
 
 let
diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index 1ed3601270f8..0a35137b4aad 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -5,7 +5,10 @@
 , supportedSystems ? [ "x86_64-linux" "x86_64-darwin" ]
 }:
 
-with import ./release-lib.nix { inherit supportedSystems; };
+with import ./release-lib.nix {
+  inherit supportedSystems;
+  system = "x86_64-linux";
+};
 
 {
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index f832268899d0..2aa91fac0681 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -19,7 +19,10 @@
 ,  nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }
 }:
 
-with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs; };
+with import ./release-lib.nix {
+  inherit supportedSystems scrubJobs nixpkgsArgs;
+  system = "x86_64-linux";
+};
 
 let
 
