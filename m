From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] easyrpg-player, libretro.easyrpg: share version and source
Date: Wed, 23 Dec 2026 18:34:04 +0000
Message-ID: <606572.patch.325568a9ef70@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/325568a9ef70158ffa4db522560cc2668ba969b1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223183404.6k-L3fRpfwBPMoyinleGEy3dvMD6HLcNiot48Ehs4TA@z>

---
 pkgs/by-name/ea/easyrpg-player/package.nix    |  1 +
 .../li/libretroPackages/cores/easyrpg.nix     | 21 +++++--------------
 2 files changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index cfdc0343ead1..11834ca35f9d 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "Player";
     tag = finalAttrs.version;
     hash = "sha256-9bjL+agKXn6zYkJY6keXQJcxF6hzgSfGvYy9T+hBo0E=";
+    # shared with libretro.easyrpg
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
index 5dbcc9e0bbe1..c6e56cda74ae 100644
--- a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  fetchFromGitHub,
   mkLibretroCore,
-  nix-update-script,
   asciidoctor,
   cmake,
   doxygen,
+  easyrpg-player,
   pkg-config,
   flac,
   fluidsynth,
@@ -28,18 +27,9 @@
   speexdsp,
   wildmidi,
 }:
-mkLibretroCore rec {
+mkLibretroCore {
   core = "easyrpg";
-  # liblcf needs to be updated before this.
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "EasyRPG";
-    repo = "Player";
-    rev = version;
-    hash = "sha256-9bjL+agKXn6zYkJY6keXQJcxF6hzgSfGvYy9T+hBo0E=";
-    fetchSubmodules = true;
-  };
+  inherit (easyrpg-player) version src;
 
   extraNativeBuildInputs = [
     asciidoctor
@@ -76,9 +66,8 @@ mkLibretroCore rec {
   ];
   makefile = "Makefile";
 
-  # Since liblcf needs to be updated before this, we should not
-  # use the default unstableGitUpdater.
-  passthru.updateScript = nix-update-script { };
+  # updated with easyrpg-player
+  passthru.updateScript = null;
 
   meta = {
     description = "EasyRPG Player libretro port";
