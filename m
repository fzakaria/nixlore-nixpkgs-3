From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blender: fix OpenTimelineIO on Darwin
Date: Sun, 20 Dec 2026 20:34:35 +0000
Message-ID: <605195.patch.3e89c10272bf@nixpkgs.nixlore.dev>
In-Reply-To: <605195@nixpkgs.nixlore.dev>
References: <605195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605195/commits/3e89c10272bf1948d8da19cfe5bfc1f6885ccd4f
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 9e1900be0334..6fe47674c297 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -127,9 +127,26 @@ let
       zlib
     ];
 
-    cmakeFlags = old.cmakeFlags ++ [
-      "-DOTIO_FIND_MINIZIP_NG=1"
-    ];
+    cmakeFlags =
+      old.cmakeFlags
+      ++ [
+        "-DOTIO_FIND_MINIZIP_NG=1"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # OTIO builds for both arm64 and x86_64 by default, but its dependencies
+        # only provide the host architecture, so linking the other one fails.
+        (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+        (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
+      ];
+
+    ${if stdenv.hostPlatform.isDarwin then "postPatch" else null} = (old.postPatch or "") + ''
+      # @loader_path makes Blender look for OTIO libraries next to its executable.
+      # Use the absolute store paths provided by the CMake setup hook instead.
+      for subdir in opentime opentimelineio; do
+        substituteInPlace "src/$subdir/CMakeLists.txt" \
+          --replace-fail 'INSTALL_NAME_DIR "@loader_path"' ""
+      done
+    '';
   });
 in
 
