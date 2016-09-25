From: "lummax" <luogpg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] glslang: 2016-07-27 -> 2016-07-16
Date: Sun, 25 Sep 2016 00:35:18 +0000
Message-ID: <18940.patch.9abbdf028709@nixpkgs.nixlore.dev>
In-Reply-To: <18940@nixpkgs.nixlore.dev>
References: <18940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18940/commits/9abbdf0287095751ba58a5e4aad660dabb322f8b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulkan-loader` requires a specific version of `glslang` as specified in
`<vulkan-loader-repo>/glslang_revision`.
---
 pkgs/development/compilers/glslang/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
index 3d0785f702cc..5c88a4441f25 100644
--- a/pkgs/development/compilers/glslang/default.nix
+++ b/pkgs/development/compilers/glslang/default.nix
@@ -2,13 +2,15 @@
 
 stdenv.mkDerivation rec {
   name = "glslang-${version}";
-  version = "2016-07-27";
+  version = "2016-07-16";
 
+  # `vulkan-loader` requires a specific version of `glslang` as specified in
+  # `<vulkan-loader-repo>/glslang_revision`.
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "8c8505c60454549181d78301933f3f108e2f55e6";
-    sha256 = "1219sq86pz6k8nzg9sqm34b0rdv6kkjirg54y6b2r5ak568r4kwx";
+    rev = "e4821e43c86d97bcf65fb07c1f70471b7102978d";
+    sha256 = "0vnfl8r5ssil1sffgk9sf7c7n5l3775pfizxgb1bcyvm84vw0pr3";
   };
 
   patches = [ ./install-headers.patch ];
