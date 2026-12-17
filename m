From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarf-fortress-packages.dwarf-fortress_0_44_12: fix evaluation without gtk2
Date: Thu, 17 Dec 2026 12:58:34 +0000
Message-ID: <603762.patch.b816f1e3d064@nixpkgs.nixlore.dev>
In-Reply-To: <603762@nixpkgs.nixlore.dev>
References: <603762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603762/commits/b816f1e3d064d68f16aa171e722c92150a2385b2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dw/dwarf-fortress/unfuck.nix | 31 ++++++++---------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/dw/dwarf-fortress/unfuck.nix b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
index b1dd91ae9060..042cafbb5abc 100644
--- a/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
+++ b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
@@ -12,8 +12,6 @@
   glew,
   openal-soft,
   ncurses,
-  glib,
-  gtk2,
   gtk3,
   libsndfile,
   zlib,
@@ -80,14 +78,17 @@ stdenv.mkDerivation {
       --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
 
     sed -i "1i #include <cstdint>" g_src/files.h
+  ''
+  # Use GTK 3 like 0.47.05, as upstream did in
+  # https://github.com/svenstaro/dwarf_fortress_unfuck/commit/49223b16c752deec3802a1cc6db887dc0f06b408
+  + lib.optionalString (versionOlder release.unfuckRelease "0.47.05") ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "find_package(GTK2 REQUIRED gtk)" "find_package(PkgConfig REQUIRED)
+    pkg_search_module(GTK REQUIRED gtk+-3.0)" \
+      --replace-fail "\''${GTK2_INCLUDE_DIRS}" "\''${GTK_INCLUDE_DIRS}" \
+      --replace-fail "\''${GTK2_LIBRARIES}" "\''${GTK_LIBRARIES}"
   '';
 
-  # Only needed to find GTK 2, see below.
-  cmakeFlags = lib.optionals (versionOlder release.unfuckRelease "0.47.05") [
-    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
-    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -103,18 +104,8 @@ stdenv.mkDerivation {
     libsndfile
     zlib
     libGL
-  ]
-  # switched to gtk3 in 0.47.05
-  ++ (
-    if versionOlder release.unfuckRelease "0.47.05" then
-      [
-        gtk2
-      ]
-    else
-      [
-        gtk3
-      ]
-  );
+    gtk3
+  ];
 
   # Don't strip unused symbols; dfhack hooks into some of them.
   dontStrip = true;
