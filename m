From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjpeg_turbo: use system zlib
Date: Fri, 01 Jan 2027 01:57:00 +0000
Message-ID: <610022.patch.e1eefa5f1397@nixpkgs.nixlore.dev>
In-Reply-To: <610022@nixpkgs.nixlore.dev>
References: <610022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610022/commits/e1eefa5f1397c99ce76fc31858e6e4646450b06a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 35d678ac11a7..b27fa221450e 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -6,6 +6,7 @@
   nasm,
   openjdk,
   jna,
+  zlib,
   enableJava ? false, # whether to build the java wrapper
   enableJpeg7 ? false, # whether to build libjpeg with v7 compatibility
   enableJpeg8 ? false, # whether to build libjpeg with v8 compatibility
@@ -66,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     openjdk
   ];
 
+  buildInputs = [ zlib ];
+
   strictDeps = true;
 
   cmakeFlags = [
@@ -73,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_SHARED" enableShared)
     (lib.cmakeBool "WITH_JPEG7" enableJpeg7)
     (lib.cmakeBool "WITH_JPEG8" enableJpeg8)
+    (lib.cmakeBool "WITH_SYSTEM_ZLIB" true)
   ]
   ++ lib.optionals enableJava [
     (lib.cmakeFeature "WITH_JNA" "${jna}/share/java/jna.jar")
