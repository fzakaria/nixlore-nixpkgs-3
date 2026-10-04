From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/52] libretro.{beetle-saturn,blastem,flycast,puae2021}: enable on darwin
Date: Sun, 04 Oct 2026 18:43:51 +0000
Message-ID: <570239.patch.9705a2ea3d45@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/9705a2ea3d4544a58ceff36c249430b1580569da
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 1 +
 pkgs/by-name/li/libretroPackages/cores/blastem.nix       | 2 +-
 pkgs/by-name/li/libretroPackages/cores/flycast.nix       | 1 +
 pkgs/by-name/li/libretroPackages/cores/puae2021.nix      | 1 +
 4 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index eddfe53324b4..54fd32b4d0f0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -21,6 +21,7 @@ mkLibretroCore {
     homepage = "https://github.com/libretro/beetle-saturn-libretro";
     license = lib.licenses.gpl2Only;
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index 9d2b950c4545..822d5c393e5f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -22,6 +22,6 @@ mkLibretroCore {
     description = "Port of BlastEm to libretro";
     homepage = "https://github.com/libretro/blastem";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index e0a71675e9c0..51e4d124939d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -31,6 +31,7 @@ mkLibretroCore {
     homepage = "https://github.com/flyinghead/flycast";
     license = lib.licenses.gpl2Only;
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
diff --git a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
index 8015694a0a09..03a21a9299e8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
@@ -28,6 +28,7 @@ mkLibretroCore {
     homepage = "https://github.com/libretro/libretro-uae";
     license = lib.licenses.gpl2Only;
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
