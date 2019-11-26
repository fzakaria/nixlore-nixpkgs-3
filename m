From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/73] feat: make it build
Date: Tue, 26 Nov 2019 03:10:22 +0000
Message-ID: <74242.patch.060ea83cef0b@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/060ea83cef0b465d4b988b60fbf4f266929ba995
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 3 ++-
 pkgs/desktops/cinnamon/cjs/default.nix                   | 4 ++--
 pkgs/desktops/cinnamon/default.nix                       | 2 +-
 pkgs/top-level/all-packages.nix                          | 2 ++
 4 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index a5f628739897..c5a437c2a4c3 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -31,7 +31,8 @@ in
       name = "cinnamon";
       bgSupport = true;
       start = ''
-        ${pkgs.runtimeShell} # TODO &
+        ${pkgs.runtimeShell} cinnamon-session-cinnamon &
+        # or cinnamon-session-cinnamon2d for 2d/sw-rendering. how to add?
         waitPID=$!
       '';
     }];
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index cb6d27b39742..3e1da8ea1c9e 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -1,4 +1,4 @@
-{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_52, stdenv }:
+{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_60, stdenv }:
 
 stdenv.mkDerivation rec {
   pname = "cjs";
@@ -11,6 +11,6 @@ stdenv.mkDerivation rec {
     sha256 = "1yvzvfm1z0d8ca9vk9s0gbsir0ln7mcmlbczf0hh8vzpsg7m1zk5";
   };
 
-  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_52 ];
+  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_60 ];
   nativeBuildInputs = [ autoreconfHook ];
 }
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index c69821accd32..b67ffb6b2f7e 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -8,7 +8,7 @@ let
     cinnamon = callPackage ./cinnamon { };
     cinnamon-desktop = callPackage ./cinnamon-desktop { };
     cinnamon-menus = callPackage ./cinnamon-menus { };
-    cinnamon-session = callPackage ./cinnamon-session { gconf = super.gnome2.GConf; };
+    cinnamon-session = callPackage ./cinnamon-session { gconf = self.gnome2.GConf; };
     cinnamon-settings-daemon = callPackage ./cinnamon-settings-daemon { };
     cjs = callPackage ./cjs { };
     muffin = callPackage ./muffin { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce42f22d8e1c..0f0c49345f4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23356,6 +23356,8 @@ in
 
   ### DESKTOP ENVIRONMENTS
 
+  cinnamon = recurseIntoAttrs (callPackage ../desktops/cinnamon { });
+
   deepin = recurseIntoAttrs (import ../desktops/deepin {
     inherit pkgs libsForQt5;
     inherit (lib) makeScope;
