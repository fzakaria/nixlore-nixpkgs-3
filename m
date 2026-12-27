From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] xfce4-windowck-plugin: 0.6.1 -> 0.6.2
Date: Sun, 27 Dec 2026 15:39:15 +0000
Message-ID: <608103.patch.25fa6c847b0a@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/25fa6c847b0ae0a1235490c8420a4a592c8cb5d2
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin/-/compare/xfce4-windowck-plugin-0.6.1...xfce4-windowck-plugin-0.6.2
---
 pkgs/by-name/xf/xfce4-windowck-plugin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix b/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
index 638db060387b..ca35f114e408 100644
--- a/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
@@ -9,9 +9,9 @@
   python3,
   glib,
   gtk3,
-  libwnck,
   libxfce4ui,
   libxfce4util,
+  libxfce4windowing,
   xfce4-panel,
   xfconf,
   gitUpdater,
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-windowck-plugin";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-windowck-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-windowck-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ay4wXXTxe9ZbKL0mDPGS/PiqDfM9EWCH5IX9E2i3zzk=";
+    hash = "sha256-yAP7fC+V1l6iy/XzBMWQ/RBEFSPN9SmhkttaH3oG7BA=";
   };
 
   strictDeps = true;
@@ -40,9 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk3
-    libwnck
     libxfce4ui
     libxfce4util
+    libxfce4windowing
     xfce4-panel
     xfconf
   ];
