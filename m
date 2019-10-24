From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimThemes: fix version
Date: Thu, 24 Oct 2019 15:47:49 +0000
Message-ID: <71916.patch.abdc7739c7dd@nixpkgs.nixlore.dev>
In-Reply-To: <71916@nixpkgs.nixlore.dev>
References: <71916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71916/commits/abdc7739c7ddfdd112fdcf5e5926d08f909e459e
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/slim/themes.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/display-managers/slim/themes.nix b/pkgs/applications/display-managers/slim/themes.nix
index b1be24f3e1d6..dddd9882ae6e 100644
--- a/pkgs/applications/display-managers/slim/themes.nix
+++ b/pkgs/applications/display-managers/slim/themes.nix
@@ -4,7 +4,7 @@
 
 let
   buildTheme =
-    {fullName, src, version ? "testing"}:
+    {fullName, src, version ? "unstable"}:
 
     stdenv. mkDerivation rec {
       name = "${fullName}-${version}";
@@ -93,8 +93,8 @@ in {
   };
 
   lunar = buildTheme {
-    fullName = "lunar-0.4";
-    version = "";
+    fullName = "lunar";
+    version = "0.4";
     src = fetchurl {
       url = "mirror://sourceforge/slim.berlios/slim-lunar-0.4.tar.bz2";
       sha256 = "1543eb45e4d664377e0dd4f7f954aba005823034ba9692624398b3d58be87d76";
@@ -175,6 +175,7 @@ in {
 
   nixosSlim = buildTheme {
     fullName = "nixos-slim";
+    version = "2.0";
     src = fetchurl {
       url = "https://github.com/jagajaga/nixos-slim-theme/archive/2.0.tar.gz";
       sha256 = "0lldizhigx7bjhxkipii87y432hlf5wdvamnfxrryf9z7zkfypc8";
