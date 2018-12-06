From: "eburimu" <urusan80@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: fix cross make-fonts-cache & make-fonts-config
Date: Thu, 06 Dec 2018 01:00:01 +0000
Message-ID: <51601.patch.508cbf4d25ae@nixpkgs.nixlore.dev>
In-Reply-To: <51601@nixpkgs.nixlore.dev>
References: <51601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51601/commits/508cbf4d25aeead1442a4c3ef1ee1336cc703645
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/make-fonts-cache.nix | 4 ++--
 pkgs/development/libraries/fontconfig/make-fonts-conf.nix  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 1c88235b9257..dcef4a4b205f 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -1,8 +1,8 @@
-{ runCommand, lib, fontconfig, fontDirectories }:
+{ runCommand, lib, fontconfig, fontDirectories, buildPackages }:
 
 runCommand "fc-cache"
   rec {
-    buildInputs = [ fontconfig.bin ];
+    nativeBuildInputs = [ buildPackages.fontconfig.bin ];
     preferLocalBuild = true;
     passAsFile = [ "fontDirs" ];
     fontDirs = ''
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index 3cd4a894b37f..4d353f5d7e26 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -2,7 +2,7 @@
 
 runCommand "fonts.conf"
   {
-    buildInputs = [ libxslt fontconfig ];
+    nativeBuildInputs = [ libxslt fontconfig ];
     # Add a default font for non-nixos systems, <1MB and in nixos defaults.
     fontDirectories = fontDirectories ++ [ dejavu_fonts.minimal ];
   }
