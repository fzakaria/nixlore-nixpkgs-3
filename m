From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] treewide: sync gnome circle team packages with upstream
Date: Thu, 24 Dec 2026 09:41:15 +0000
Message-ID: <606832.patch.9ddfe43c8ffb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/9ddfe43c8ffbf5f1289a7a8495cba87052a36984
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094115.7UyTOUI70BYrz8fDPeaIzDpXeZaw1E0zMu1jCcJ5g4A@z>

(cherry picked from commit e50f2be66280cb39c093b1f70fdaabd073837580)
---
 pkgs/by-name/ba/bazaar/package.nix         | 1 +
 pkgs/by-name/ca/cartridges/package.nix     | 1 -
 pkgs/by-name/co/concessio/package.nix      | 2 +-
 pkgs/by-name/de/decibels/package.nix       | 5 +----
 pkgs/by-name/gn/gnome-mahjongg/package.nix | 6 +++++-
 pkgs/by-name/gr/gradia/package.nix         | 1 +
 pkgs/by-name/he/health/package.nix         | 1 -
 pkgs/by-name/le/letterpress/package.nix    | 1 -
 pkgs/by-name/wo/wordbook/package.nix       | 1 +
 9 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index a9837f266f7f..62b74a0d75e0 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -126,5 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "bazaar";
     platforms = lib.platforms.linux;
+    teams = [ lib.teams.gnome-circle ];
   };
 })
diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 6a176888b48b..9b5cab0dd514 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -86,7 +86,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://apps.gnome.org/Cartridges/";
     changelog = "https://github.com/kra-mo/cartridges/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.gnome-circle ];
     mainProgram = "cartridges";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/co/concessio/package.nix b/pkgs/by-name/co/concessio/package.nix
index 6a31f57378b6..bde230d298f2 100644
--- a/pkgs/by-name/co/concessio/package.nix
+++ b/pkgs/by-name/co/concessio/package.nix
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Understand File Permissions";
     homepage = "https://github.com/ronniedroid/concessio";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "io.github.ronniedroid.concessio";
     platforms = lib.intersectLists lib.platforms.linux gjs.meta.platforms;
+    teams = [ lib.teams.gnome-circle ];
   };
 })
diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
index 3aa36bb076fe..918925d5a6b2 100644
--- a/pkgs/by-name/de/decibels/package.nix
+++ b/pkgs/by-name/de/decibels/package.nix
@@ -65,10 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/decibels";
     changelog = "https://gitlab.gnome.org/GNOME/decibels/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = lib.licenses.gpl3Only;
-    teams = [
-      lib.teams.gnome
-      lib.teams.gnome-circle
-    ];
+    teams = [ lib.teams.gnome ];
     mainProgram = "org.gnome.Decibels";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
index 3993958580ff..657ddf06e938 100644
--- a/pkgs/by-name/gn/gnome-mahjongg/package.nix
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -58,8 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     description = "Disassemble a pile of tiles by removing matching pairs";
     mainProgram = "gnome-mahjongg";
-    teams = [ lib.teams.gnome ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
+    teams = [
+      lib.teams.gnome
+      lib.teams.gnome-circle
+    ];
+
   };
 })
diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
index 4b41f8ab1021..e9a7906e15ec 100644
--- a/pkgs/by-name/gr/gradia/package.nix
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -96,5 +96,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
     mainProgram = "gradia";
     platforms = lib.platforms.linux;
+    teams = [ lib.teams.gnome-circle ];
   };
 })
diff --git a/pkgs/by-name/he/health/package.nix b/pkgs/by-name/he/health/package.nix
index 71eb20dd4d58..fe753ed7da0c 100644
--- a/pkgs/by-name/he/health/package.nix
+++ b/pkgs/by-name/he/health/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation rec {
     homepage = "https://apps.gnome.org/app/dev.Cogitri.Health";
     license = lib.licenses.gpl3Plus;
     mainProgram = "dev.Cogitri.Health";
-    teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
index 3c2cf624b4b1..a88d1b971f56 100644
--- a/pkgs/by-name/le/letterpress/package.nix
+++ b/pkgs/by-name/le/letterpress/package.nix
@@ -74,7 +74,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://gitlab.gnome.org/World/Letterpress/-/releases/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.linux;
     mainProgram = "letterpress";
   };
diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
index b8c19c674cef..3a0dd3e221a6 100644
--- a/pkgs/by-name/wo/wordbook/package.nix
+++ b/pkgs/by-name/wo/wordbook/package.nix
@@ -97,5 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ zendo ];
     mainProgram = "wordbook";
+    teams = [ lib.teams.gnome-circle ];
   };
 })
