From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop simonvandel
Date: Fri, 01 Jan 2027 00:58:24 +0000
Message-ID: <610008.patch.f0450c715396@nixpkgs.nixlore.dev>
In-Reply-To: <610008@nixpkgs.nixlore.dev>
References: <610008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610008/commits/f0450c7153968b7b7ec2808b24f3a604a65d8309
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024 and no longer a member of the GitHub org.

(cherry picked from commit 12b78805d795c464709be8e78e2d778f5253ce8d)
---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/by-name/ar/arc-theme/package.nix       | 1 -
 pkgs/by-name/su/sundtek/package.nix         | 2 +-
 pkgs/os-specific/linux/mba6x_bl/default.nix | 2 +-
 4 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 17eb8bb1239e..9faf9c258472 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27734,12 +27734,6 @@
     githubId = 254799;
     name = "Simon Kämpe";
   };
-  simonvandel = {
-    email = "simon.vandel@gmail.com";
-    github = "simonvandel";
-    githubId = 2770647;
-    name = "Simon Vandel Sillesen";
-  };
   sinanmohd = {
     name = "Sinan Mohd";
     email = "sinan@sinanmohd.com";
diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index b8382bcee0e2..27174d92ccfe 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       kira-bruneau
       romildo
-      simonvandel
     ];
   };
 }
diff --git a/pkgs/by-name/su/sundtek/package.nix b/pkgs/by-name/su/sundtek/package.nix
index f25a5fbf76e1..de9f5499c45b 100644
--- a/pkgs/by-name/su/sundtek/package.nix
+++ b/pkgs/by-name/su/sundtek/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Sundtek MediaTV driver";
-    maintainers = [ lib.maintainers.simonvandel ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.unix;
     license = lib.licenses.unfree;
diff --git a/pkgs/os-specific/linux/mba6x_bl/default.nix b/pkgs/os-specific/linux/mba6x_bl/default.nix
index 977bc6d16bf4..859625e716d8 100644
--- a/pkgs/os-specific/linux/mba6x_bl/default.nix
+++ b/pkgs/os-specific/linux/mba6x_bl/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     # API removal: https://github.com/torvalds/linux/commit/77ab9d4d44cd235322d2f30b1c4026302c3ce8c6
     broken = kernel.kernelAtLeast "6.1";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.simonvandel ];
+    maintainers = [ ];
   };
 }
