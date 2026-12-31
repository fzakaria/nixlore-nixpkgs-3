From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop mimame
Date: Thu, 31 Dec 2026 17:05:26 +0000
Message-ID: <609901.patch.b143fc1c9416@nixpkgs.nixlore.dev>
In-Reply-To: <609901@nixpkgs.nixlore.dev>
References: <609901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609901/commits/b143fc1c9416d30a0f93de704e64657919b33363
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 6 ------
 pkgs/by-name/bc/bcftools/package.nix         | 2 +-
 pkgs/by-name/ca/carapace/package.nix         | 2 +-
 pkgs/by-name/cy/cytoscape/package.nix        | 2 +-
 pkgs/by-name/ge/geoclue2/package.nix         | 1 -
 pkgs/by-name/go/gomi/package.nix             | 1 -
 pkgs/by-name/gt/gthumb/package.nix           | 1 -
 pkgs/by-name/ht/htslib/package.nix           | 2 +-
 pkgs/by-name/ig/igv/package.nix              | 1 -
 pkgs/by-name/kl/klavaro/package.nix          | 1 -
 pkgs/by-name/me/meld/package.nix             | 1 -
 pkgs/by-name/sa/samtools/package.nix         | 1 -
 pkgs/by-name/sh/shared-mime-info/package.nix | 2 +-
 pkgs/by-name/tu/tuckr/package.nix            | 2 +-
 pkgs/by-name/we/weka/package.nix             | 2 +-
 pkgs/by-name/xp/xplr/package.nix             | 1 -
 16 files changed, 7 insertions(+), 21 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6167dd8c68f4..eb720754620f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19957,12 +19957,6 @@
     githubId = 55756477;
     name = "Míma Hlaváček";
   };
-  mimame = {
-    email = "miguel.madrid.mencia@gmail.com";
-    github = "mimame";
-    githubId = 3269878;
-    name = "Miguel Madrid Mencía";
-  };
   mimvoid = {
     github = "mimvoid";
     githubId = 153698678;
diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index c6385aea7150..e2e014d24d94 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.htslib.org/";
     changelog = "https://github.com/samtools/bcftools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.mimame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix
index 5ca9b5b14934..2b367e96c3d2 100644
--- a/pkgs/by-name/ca/carapace/package.nix
+++ b/pkgs/by-name/ca/carapace/package.nix
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
     description = "Multi-shell multi-command argument completer";
     homepage = "https://carapace.sh/";
     changelog = "https://github.com/carapace-sh/carapace-bin/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ mimame ];
+    maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "carapace";
   };
diff --git a/pkgs/by-name/cy/cytoscape/package.nix b/pkgs/by-name/cy/cytoscape/package.nix
index a2d323e4e5eb..8ff81178756b 100644
--- a/pkgs/by-name/cy/cytoscape/package.nix
+++ b/pkgs/by-name/cy/cytoscape/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "General platform for complex network analysis and visualization";
     mainProgram = "cytoscape";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.mimame ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ge/geoclue2/package.nix b/pkgs/by-name/ge/geoclue2/package.nix
index fc2131728e57..284af09b8f6a 100644
--- a/pkgs/by-name/ge/geoclue2/package.nix
+++ b/pkgs/by-name/ge/geoclue2/package.nix
@@ -125,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/${finalAttrs.version}/NEWS";
     maintainers = with lib.maintainers; [
       raskin
-      mimame
     ];
     platforms = with lib.platforms; linux ++ darwin;
     license = lib.licenses.lgpl2Plus;
diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 238e7c2e9a86..07f1702d869f 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -45,7 +45,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/babarot/gomi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      mimame
       ozkutuk
     ];
     mainProgram = "gomi";
diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index 2918cba92e4f..fcadd31279b0 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       bobby285271
-      mimame
     ];
   };
 })
diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index 9422291194ba..4c60b6799392 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.htslib.org/";
     changelog = "https://github.com/samtools/htslib/releases/tag/${finalAttrs.version}";
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.mimame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ig/igv/package.nix b/pkgs/by-name/ig/igv/package.nix
index fe44f26e5ca1..526062671b22 100644
--- a/pkgs/by-name/ig/igv/package.nix
+++ b/pkgs/by-name/ig/igv/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = [
-      lib.maintainers.mimame
       lib.maintainers.rollf
     ];
   };
diff --git a/pkgs/by-name/kl/klavaro/package.nix b/pkgs/by-name/kl/klavaro/package.nix
index 85235355eb43..36237f540832 100644
--- a/pkgs/by-name/kl/klavaro/package.nix
+++ b/pkgs/by-name/kl/klavaro/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      mimame
       davidak
     ];
   };
diff --git a/pkgs/by-name/me/meld/package.nix b/pkgs/by-name/me/meld/package.nix
index 4be9a29fdd58..ec852055d7dd 100644
--- a/pkgs/by-name/me/meld/package.nix
+++ b/pkgs/by-name/me/meld/package.nix
@@ -81,7 +81,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       jtojnar
-      mimame
     ];
     mainProgram = "meld";
   };
diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
index 64111624de5e..5262dd5c7dec 100644
--- a/pkgs/by-name/sa/samtools/package.nix
+++ b/pkgs/by-name/sa/samtools/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/samtools/samtools/releases/tag/${finalAttrs.version}";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      mimame
       unode
     ];
   };
diff --git a/pkgs/by-name/sh/shared-mime-info/package.nix b/pkgs/by-name/sh/shared-mime-info/package.nix
index dc4bb71fb26b..6750124747cc 100644
--- a/pkgs/by-name/sh/shared-mime-info/package.nix
+++ b/pkgs/by-name/sh/shared-mime-info/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://freedesktop.org/wiki/Software/shared-mime-info";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.mimame ];
+    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
     mainProgram = "update-mime-database";
   };
diff --git a/pkgs/by-name/tu/tuckr/package.nix b/pkgs/by-name/tu/tuckr/package.nix
index 39f8af6d2ad6..423f775f6508 100644
--- a/pkgs/by-name/tu/tuckr/package.nix
+++ b/pkgs/by-name/tu/tuckr/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/RaphGL/Tuckr";
     changelog = "https://github.com/RaphGL/Tuckr/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ mimame ];
+    maintainers = [ ];
     mainProgram = "tuckr";
   };
 })
diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
index 4e34709e3c67..4af04163349c 100644
--- a/pkgs/by-name/we/weka/package.nix
+++ b/pkgs/by-name/we/weka/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "weka";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.mimame ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/xp/xplr/package.nix b/pkgs/by-name/xp/xplr/package.nix
index 7566f89a12a5..f5f499571752 100644
--- a/pkgs/by-name/xp/xplr/package.nix
+++ b/pkgs/by-name/xp/xplr/package.nix
@@ -44,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       sayanarijit
       suryasr007
-      mimame
     ];
   };
 })
