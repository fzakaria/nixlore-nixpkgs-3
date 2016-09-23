From: "lummax" <luogpg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vulkan-loader: add `spirv-tools` as dependency
Date: Fri, 23 Sep 2016 02:51:01 +0000
Message-ID: <18863.patch.e21a4f7dfb1f@nixpkgs.nixlore.dev>
In-Reply-To: <18863@nixpkgs.nixlore.dev>
References: <18863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18863/commits/e21a4f7dfb1ff43bd4a5738f1ecd483a87f7682c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vulkan-loader/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index a5c8fb8766ee..28da27372c49 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchgit, fetchFromGitHub, cmake, git, python3, libxcb
-, python3Packages, glslang, pkgconfig, x11 }:
+{ stdenv, fetchgit, fetchFromGitHub, cmake, pkgconfig, git, python3,
+  python3Packages, glslang, spirv-tools, x11, libxcb}:
 
 assert stdenv.system == "x86_64-linux";
 
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "1y42rlffmr80rd4m0xfv2mfwd9qvd680i18vr0xs109narb6fm4f";
   };
 
-  buildInputs = [ cmake git python3 libxcb python3Packages.lxml glslang
-                  pkgconfig x11
+  buildInputs = [ cmake pkgconfig git python3 python3Packages.lxml
+                  glslang spirv-tools x11 libxcb
                 ];
 
   installPhase = ''
