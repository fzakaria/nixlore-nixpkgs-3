From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] commet-chat: make extraWrapProgramArgs a list, clean up
Date: Thu, 26 Nov 2026 14:41:29 +0000
Message-ID: <593662.patch.dc051841b466@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/dc051841b466b96db05eeb912be6a26e46e9bde7
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144129.mTP_Beb4cnRyqhgGkU7fweYE3pqWgoWlcjVwfghzghA@z>

---
 pkgs/by-name/co/commet-chat/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
index f0e2d3703846..4bdb6d095a68 100644
--- a/pkgs/by-name/co/commet-chat/package.nix
+++ b/pkgs/by-name/co/commet-chat/package.nix
@@ -47,10 +47,8 @@ flutter341.buildFlutterApplication (finalAttrs: {
       find $out -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  strictDeps = true;
   sourceRoot = "${finalAttrs.src.name}/commet";
 
-  pubspecLockFilePath = "../pubspec.lock";
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   gitHashes = {
@@ -138,7 +136,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
     packageRun build_runner build --delete-conflicting-outputs
   '';
 
-  extraWrapProgramArgs = "--suffix LD_LIBRARY_PATH : $out/app/commet-chat/lib";
+  extraWrapProgramArgs = [
+    "--suffix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/commet-chat/lib"
+  ];
 
   postInstall = ''
     mkdir -p $out/share/applications
@@ -154,7 +157,6 @@ flutter341.buildFlutterApplication (finalAttrs: {
     patchelf --add-rpath ${libwebrtcRpath} $out/app/commet-chat/lib/libwebrtc.so
   '';
 
-  __structuredAttrs = true;
   meta = {
     homepage = "https://commet.chat";
     description = "Client for Matrix focused on providing a feature rich experience while maintaining a simple interface";
