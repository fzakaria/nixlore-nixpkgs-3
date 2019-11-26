From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/73] fix: cairo bug
Date: Tue, 26 Nov 2019 03:11:22 +0000
Message-ID: <74242.patch.e8244e59a7c6@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/e8244e59a7c66c324a917dd6d9b378d195d56e06
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cjs/default.nix | 30 +++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 6c2bfa9dcb3b..68de59f16768 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -1,4 +1,14 @@
-{ autoconf-archive, autoreconfHook, dbus-glib, fetchFromGitHub, gobject-introspection, pkgconfig, spidermonkey_52, stdenv, wrapGAppsHook }:
+{ autoconf-archive,
+  autoreconfHook,
+  dbus-glib,
+  fetchFromGitHub,
+  gobject-introspection,
+  pkgconfig,
+  spidermonkey_52,
+  stdenv,
+  wrapGAppsHook,
+  python3
+  cairo }:
 
 stdenv.mkDerivation rec {
   pname = "cjs";
@@ -11,8 +21,22 @@ stdenv.mkDerivation rec {
     sha256 = "0q5h2pbwysc6hwq5js3lwi6zn7i5qjjy070ynfhfn3z69lw5iz2d";
   };
 
-  buildInputs = [ autoconf-archive dbus-glib pkgconfig spidermonkey_52 ];
-  nativeBuildInputs = [ autoreconfHook wrapGAppsHook gobject-introspection ];
+  buildInputs = [
+    autoconf-archive
+    dbus-glib
+    pkgconfig
+    spidermonkey_52
+
+    # test: try to fix cairo bug
+    (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
+    cairo
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    wrapGAppsHook
+    gobject-introspection
+  ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/linuxmint/cinnamon-translations";
