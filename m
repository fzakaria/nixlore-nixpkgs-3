From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_turbo: use system zlib
Date: Sat, 02 Jan 2027 06:43:34 +0000
Message-ID: <610455.patch.b2614166f482@nixpkgs.nixlore.dev>
In-Reply-To: <610455@nixpkgs.nixlore.dev>
References: <610455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610455/commits/b2614166f48267b00ed2f805c7a07b9deb7be159
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102064334.5oY65RF3LBANOk-14A1oEbpGTPtl8vQW0pP8Vh54e-M@z>

(cherry picked from commit e1eefa5f1397c99ce76fc31858e6e4646450b06a)
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index fc49d773e6ce..b4f3517d2aae 100644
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
@@ -66,11 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     openjdk
   ];
 
+  buildInputs = [ zlib ];
+
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_STATIC" enableStatic)
     (lib.cmakeBool "ENABLE_SHARED" enableShared)
     (lib.cmakeBool "WITH_JPEG7" enableJpeg7)
     (lib.cmakeBool "WITH_JPEG8" enableJpeg8)
+    (lib.cmakeBool "WITH_SYSTEM_ZLIB" true)
   ]
   ++ lib.optionals enableJava [
     (lib.cmakeFeature "WITH_JNA" "${jna}/share/java/jna.jar")
