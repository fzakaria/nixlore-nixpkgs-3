From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 08 Oct 2026 22:13:20 +0000
Message-ID: <571896.patch.65be3cb6f150@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896/commits/65be3cb6f150e8a96966c19c049d31fb5cf77e52
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ilkecan <ilkecan@protonmail.com>
---
 pkgs/by-name/ce/cef-binary/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 233460413970..38aa50342b71 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -37,6 +37,7 @@
     aarch64-linux = "sha256-gRYcEylZAUvKTOmV1zw9TyiEkv6FZ0vhVT1mLwne57k=";
     x86_64-linux = "sha256-6usxPmA53kZIVYk9KHxNXrTscSaXjqg8YWS/SiPcAXo=";
   },
+  withAngleLibs ? null,
 }:
 
 let
@@ -76,7 +77,7 @@ let
     attrs:
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cef-binary";
   inherit version;
 
@@ -100,8 +101,13 @@ stdenv.mkDerivation {
     sed 's/-O0/-O2/' -i cmake/cef_variables.cmake
     patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ${buildType}/chrome-sandbox
     patchelf --add-needed libudev.so --set-rpath "${rpath}" ${buildType}/libcef.so
-    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
-    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
+    ${lib.optionalString
+      (if withAngleLibs != null then withAngleLibs else lib.versionOlder finalAttrs.version "152")
+      ''
+        patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
+        patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
+      ''
+    }
     patchelf --set-rpath "${gl_rpath}" ${buildType}/libvk_swiftshader.so
     patchelf --set-rpath "${gl_rpath}" ${buildType}/libvulkan.so.1
     cp --recursive . $out
@@ -122,4 +128,4 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     platforms = builtins.attrNames srcHashes;
   };
-}
+})
