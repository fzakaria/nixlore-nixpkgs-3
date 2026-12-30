From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] alure2: add darwin support
Date: Wed, 30 Dec 2026 00:03:38 +0000
Message-ID: <609206.patch.340a74e20abb@nixpkgs.nixlore.dev>
In-Reply-To: <609206@nixpkgs.nixlore.dev>
References: <609206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609206/commits/340a74e20abb8ddcad48b1864691fafaec892e68
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/al/alure2/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alure2/package.nix b/pkgs/by-name/al/alure2/package.nix
index fb106d7fe1b3..a4b0e120abca 100644
--- a/pkgs/by-name/al/alure2/package.nix
+++ b/pkgs/by-name/al/alure2/package.nix
@@ -28,11 +28,23 @@ stdenv.mkDerivation {
     libsndfile
   ];
 
+  # libc++ only has the std::future_error constructor used here since C++17
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_CXX_STANDARD 14)" "set(CMAKE_CXX_STANDARD 17)"
+  '';
+
+  # Use openal-soft instead of the deprecated OpenAL framework
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "OPENAL_INCLUDE_DIR" "${openal}/include/AL")
+    (lib.cmakeFeature "OPENAL_LIBRARY" "${openal}/lib/libopenal.dylib")
+  ];
+
   meta = {
     description = "Utility library for OpenAL, providing a C++ API and managing common tasks that include file loading, caching, and streaming";
     homepage = "https://github.com/kcat/alure";
     license = lib.licenses.zlib;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ McSinyx ];
   };
 }
