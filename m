From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] octavePackages.general: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:54 +0000
Message-ID: <601400.patch.5e3d7b3ab4cc@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/5e3d7b3ab4cce1e925d313ad7675da593c2a7f25
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151954.Vh-7DF8XpEH1W-MRu517k605_STy1tepFT-_PVfjgT4@z>

---
 pkgs/development/octave-modules/general/default.nix | 4 ++--
 pkgs/top-level/octave-packages.nix                  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
index b0f8ece425b1..86bf51f4d498 100644
--- a/pkgs/development/octave-modules/general/default.nix
+++ b/pkgs/development/octave-modules/general/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   autoreconfHook,
-  nettle,
+  nettle_4,
 }:
 
 buildOctavePackage rec {
@@ -22,7 +22,7 @@ buildOctavePackage rec {
   ];
 
   buildInputs = [
-    nettle
+    nettle_4
   ];
 
   # autoreconfHook provides an autoreconfPhase that is run as a
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 4d1a19bdf688..3c123a56c5f9 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -107,7 +107,7 @@ makeScope newScope (
     ga = callPackage ../development/octave-modules/ga { };
 
     general = callPackage ../development/octave-modules/general {
-      nettle = pkgs.nettle;
+      nettle_4 = pkgs.nettle_4;
     };
 
     generate_html = callPackage ../development/octave-modules/generate_html { };
