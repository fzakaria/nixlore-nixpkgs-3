From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] maloader: use stdenv for specifying compiler/libc++, not inputs
Date: Thu, 22 Mar 2018 02:55:05 +0000
Message-ID: <37606.patch.3ab50d571e18@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/3ab50d571e181ae2506d4c75f212706b83d67e93
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/maloader/default.nix | 4 +---
 pkgs/top-level/darwin-packages.nix           | 1 +
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/maloader/default.nix b/pkgs/os-specific/darwin/maloader/default.nix
index 5f4306ec0c12..69d807cdf461 100644
--- a/pkgs/os-specific/darwin/maloader/default.nix
+++ b/pkgs/os-specific/darwin/maloader/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, opencflite, clang, libcxx }:
+{ stdenv, fetchgit, opencflite }:
 
 stdenv.mkDerivation {
   name = "maloader-0git";
@@ -16,8 +16,6 @@ stdenv.mkDerivation {
       ld-mac.cc
   '';
 
-  NIX_CFLAGS_COMPILE = "-I${libcxx}/include/c++/v1";
-  buildInputs = [ clang libcxx ];
   buildFlags = [ "USE_LIBCXX=1" "release" ];
 
   installPhase = ''
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 1f8039010d7b..429c67fe50e1 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -34,6 +34,7 @@ in
   DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
 
   maloader = callPackage ../os-specific/darwin/maloader {
+    stdenv = if stdenv.isDarwin then stdenv else pkgs.libcxxStdenv;
     inherit (darwin) opencflite;
   };
 
