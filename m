From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libretro.hatari: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:44 +0000
Message-ID: <608274.patch.141f133c5769@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/141f133c57697c5b487e38aafc127879a5b2f965
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/hatari.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/hatari.nix b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
index f23b7041e346..6616899c74d8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/hatari.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   cmake,
   fetchFromGitHub,
   mkLibretroCore,
@@ -24,6 +25,9 @@ mkLibretroCore {
     (lib.cmakeBool "ENABLE_LIBRETRO" true)
     (lib.cmakeBool "ENABLE_HATARI" false)
     (lib.cmakeBool "ENABLE_TOOLS" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
   ];
 
   # src/CMakeLists.txt only links libm into the standalone Hatari binary,
