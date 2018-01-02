From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mingw-w64-pthreads: The C compiler is needed
Date: Tue, 02 Jan 2018 22:39:56 +0000
Message-ID: <33357.patch.db475df127f8@nixpkgs.nixlore.dev>
In-Reply-To: <33357@nixpkgs.nixlore.dev>
References: <33357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33357/commits/db475df127f8c82853181c46501c142ff020c3d8
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a copy and paste error from the headers derivation. Also test in
release-cross.
---
 pkgs/os-specific/windows/mingw-w64/pthreads.nix | 4 ++--
 pkgs/top-level/release-cross.nix                | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index c585ab54ff89..1a33e8db07e8 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -1,9 +1,9 @@
-{ stdenvNoCC, callPackage }:
+{ stdenv, callPackage }:
 
 let
   inherit (callPackage ./common.nix {}) name src;
 
-in stdenvNoCC.mkDerivation {
+in stdenv.mkDerivation {
   name = name + "-pthreads";
   inherit src;
 
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index b00d74b5e145..ce6fba9c40f3 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -41,6 +41,7 @@ let
     libtool = nativePlatforms;
     libunistring = nativePlatforms;
     windows.wxMSW = nativePlatforms;
+    windows.mingw_w64_pthreads = nativePlatforms;
   };
 
   darwinCommon = {
