From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] xfce4-docklike-plugin: 0.5.1 -> 0.5.2
Date: Sun, 27 Dec 2026 15:39:02 +0000
Message-ID: <608103.patch.9fb20b508312@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/9fb20b508312d229c1813b831ed1beead4de1431
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-docklike-plugin/-/compare/xfce4-docklike-plugin-0.5.1...xfce4-docklike-plugin-0.5.2
---
 pkgs/by-name/xf/xfce4-docklike-plugin/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
index 521e442b8a65..727979a2c381 100644
--- a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
@@ -16,19 +16,20 @@
   libxfce4util,
   libxfce4windowing,
   xfce4-panel,
+  xfconf,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-docklike-plugin";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-docklike-plugin";
     tag = "xfce4-docklike-plugin-${finalAttrs.version}";
-    hash = "sha256-p4uRdxwV8cfRPQ3eGfa4/Wt3Im7hgze3UvK9a7pW94o=";
+    hash = "sha256-bdi7WEXQHsxbwcpHzM5HdKopUV8hUyPSrc2NjRiO0T8=";
   };
 
   strictDeps = true;
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4util
     libxfce4windowing
     xfce4-panel
+    xfconf
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "xfce4-docklike-plugin-"; };
