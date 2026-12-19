From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvAdapters.makeStaticBinaries: search for static libraries in CMake
Date: Sat, 19 Dec 2026 06:10:16 +0000
Message-ID: <604537.patch.893fc09c2e5a@nixpkgs.nixlore.dev>
In-Reply-To: <604537@nixpkgs.nixlore.dev>
References: <604537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604537/commits/893fc09c2e5ad41c12447e61f2ae6748aa11318a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/stdenv/adapters.nix     | 13 ++++++++++++-
 pkgs/test/stdenv/default.nix | 11 +++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index a6cef3632917..a8a0c57b3c3e 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -124,7 +124,18 @@ rec {
                 configureFlags = (args.configureFlags or [ ]) ++ [
                   "--disable-shared" # brrr...
                 ];
-                cmakeFlags = (args.cmakeFlags or [ ]) ++ [ "-DCMAKE_SKIP_INSTALL_RPATH=On" ];
+                cmakeFlags =
+                  let
+                    # CMake resets CMAKE_FIND_LIBRARY_SUFFIXES during compiler detection.
+                    findStaticLibraries = builtins.toFile "find-static-libraries.cmake" ''
+                      set(CMAKE_FIND_LIBRARY_SUFFIXES "''${CMAKE_STATIC_LIBRARY_SUFFIX}")
+                    '';
+                  in
+                  lib.optional stdenv.hostPlatform.hasSharedLibraries (
+                    lib.cmakeFeature "CMAKE_PROJECT_INCLUDE" findStaticLibraries
+                  )
+                  ++ (args.cmakeFlags or [ ])
+                  ++ [ "-DCMAKE_SKIP_INSTALL_RPATH=On" ];
               }
             )
         );
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index a9d7d338c209..6d490c83b834 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -674,3 +674,14 @@ in
       };
   };
 }
+// lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.hasSharedLibraries) {
+  # pngcheck uses find_package(ZLIB). Give CMake both libz.so and libz.a.
+  make-static-binaries-cmake =
+    (pkgs.pngcheck.override {
+      stdenv = pkgs.stdenvAdapters.makeStaticBinaries stdenv;
+    }).overrideAttrs
+      (previousAttrs: {
+        buildInputs = previousAttrs.buildInputs ++ [ pkgs.zlib.static ];
+        disallowedReferences = [ (lib.getLib pkgs.zlib) ];
+      });
+}
