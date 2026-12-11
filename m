From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miracle-wm: 0.11.2 -> 0.12.0
Date: Fri, 11 Dec 2026 22:24:02 +0000
Message-ID: <601059.patch.8df2612ef614@nixpkgs.nixlore.dev>
In-Reply-To: <601059@nixpkgs.nixlore.dev>
References: <601059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601059/commits/8df2612ef61499e7e38991250d9edef8116aa630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miracle-wm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index a2708710cbe2..8178abf443a6 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -37,19 +37,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miracle-wm";
-  version = "0.11.2";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "miracle-wm-org";
     repo = "miracle-wm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XYU2I3hFjtQJgHqwS6EyW5PDjPap7TG/92e1v/IXKQA=";
+    hash = "sha256-e6JP1LeROwFi5h0gJaDQ7b5baC+CJ9bmZ81pND7+WB8=";
   };
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'DESTINATION lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
-      --replace-fail '-march=native' '# -march=native'
+      --replace-fail 'DESTINATION lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}'
   '';
 
   strictDeps = true;
@@ -98,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_DEBUG_OVERLAY" true)
     (lib.cmakeBool "BUILD_ERROR_REPORTER" true)
     (lib.cmakeBool "ENABLE_LTO" true)
+    (lib.cmakeBool "ENABLE_NATIVE_ARCH" false)
     (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "FEATURE_PLUGIN_SYSTEM" true)
     (lib.cmakeBool "SYSTEMD_INTEGRATION" true)
