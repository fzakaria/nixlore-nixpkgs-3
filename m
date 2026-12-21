From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lxqt.libfm-qt: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:02:18 +0000
Message-ID: <605476.patch.3cfeb50ffed7@nixpkgs.nixlore.dev>
In-Reply-To: <605476@nixpkgs.nixlore.dev>
References: <605476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605476/commits/3cfeb50ffed7b0a8e396e1b89ac5f8e44548ffae
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/lxqt/libfm-qt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 33a74a89bdc1..2ce0936a8f3f 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -11,6 +11,7 @@
   lxqt-build-tools,
   lxqt-menu-data,
   pkg-config,
+  qtbase,
   qttools,
   wrapQtAppsHook,
   gitUpdater,
@@ -27,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mKn70TQt8/P94EVcHsLBansb0wQqWd4fIyDtI+STCpQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -42,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
     libxcb
     lxqt-menu-data
+    qtbase
   ];
 
   passthru.updateScript = gitUpdater { };
