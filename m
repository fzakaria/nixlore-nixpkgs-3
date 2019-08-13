From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: Put surfaceless last
Date: Tue, 13 Aug 2019 16:02:41 +0000
Message-ID: <66569.patch.ab85e5cf8f05@nixpkgs.nixlore.dev>
In-Reply-To: <66569@nixpkgs.nixlore.dev>
References: <66569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66569/commits/ab85e5cf8f052db42b43e1a32bb58bc3609e3849
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm being a bit superstitious, as Mesa currently only cares what the
first one in the list is, treating the rest as an (unordered) set. But
that could change in the future, and I think it's just more intuitive to
list them in priority order. Mesa's own build system tends to put
surfaceless last fwiw too.
---
 pkgs/development/libraries/mesa/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 7610b15296ee..391d9153ab52 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -8,7 +8,9 @@
 , galliumDrivers ? ["auto"]
 , driDrivers ? ["auto"]
 , vulkanDrivers ? ["auto"]
-, eglPlatforms ? [ "x11" "surfaceless" ] ++ lib.optionals stdenv.isLinux [ "wayland" "drm" ]
+, eglPlatforms ? [ "x11" ]
+    ++ lib.optionals stdenv.isLinux [ "wayland" "drm" ]
+    ++ [ "surfaceless" ] # Put last in case linear search is ever used.
 , OpenGL, Xplugin
 , withValgrind ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32, valgrind-light
 }:
