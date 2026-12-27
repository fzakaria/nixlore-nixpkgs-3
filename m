From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretro.np2kai: fix build on darwin
Date: Sun, 27 Dec 2026 21:15:52 +0000
Message-ID: <608225.patch.c01bf46ddb63@nixpkgs.nixlore.dev>
In-Reply-To: <608225@nixpkgs.nixlore.dev>
References: <608225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608225/commits/c01bf46ddb63e0b373acf9292d8238b7398fa102
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/np2kai.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
index a6d9c83c612d..77a670a9024d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   mkLibretroCore,
 }:
@@ -19,6 +20,10 @@ mkLibretroCore rec {
     # See https://github.com/AZO234/NP2kai/tags
     "NP2KAI_VERSION=rev.22"
     "NP2KAI_HASH=${builtins.substring 0 7 src.rev}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Defaults to C++11, but std::make_unique needs C++14
+    "CXX_VER="
   ];
 
   # Fix build with GCC 14
@@ -31,6 +36,10 @@ mkLibretroCore rec {
     # Missing from the list of sources, which leaves the core with undefined symbols
     substituteInPlace sdl/Makefile.common \
       --replace-fail '$(NP2_PATH)/sound/adpcmc.c' '$(NP2_PATH)/sound/adpcmc.c $(NP2_PATH)/sound/ymzadpcmc.c $(NP2_PATH)/sound/ymzadpcmg.c'
+
+    # Use the deployment target of nixpkgs
+    substituteInPlace sdl/Makefile.libretro \
+      --replace-fail '-mmacosx-version-min=10.7' ""
   '';
 
   preBuild = "cd sdl";
