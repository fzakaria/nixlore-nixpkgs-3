From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fcitx5-gtk: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:47:25 +0000
Message-ID: <605547.patch.6428a065211c@nixpkgs.nixlore.dev>
In-Reply-To: <605547@nixpkgs.nixlore.dev>
References: <605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605547/commits/6428a065211c4717b2e178143651d01680a83012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fc/fcitx5-gtk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-gtk/package.nix b/pkgs/by-name/fc/fcitx5-gtk/package.nix
index 1c51d18be6c4..a092943e5bfb 100644
--- a/pkgs/by-name/fc/fcitx5-gtk/package.nix
+++ b/pkgs/by-name/fc/fcitx5-gtk/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional (!withGTK2) "-DENABLE_GTK2_IM_MODULE=off";
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     glib
     gtk3
     gtk4
@@ -68,10 +69,12 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional withGTK2 gtk2;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    kdePackages.extra-cmake-modules
     gobject-introspection
   ];
 
