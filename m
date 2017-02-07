From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] release-cross: Try cross compiling from darwin too
Date: Tue, 07 Feb 2017 17:30:50 +0000
Message-ID: <22526.patch.23e7fa71c36e@nixpkgs.nixlore.dev>
In-Reply-To: <22526@nixpkgs.nixlore.dev>
References: <22526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22526/commits/23e7fa71c36e5cc6c555e64f72b4e06e8d858d50
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the from-darwin builds will probably fail, but I'd like to
know how.
---
 pkgs/top-level/release-cross.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index f582bcf3b323..47109b9a3cb4 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -1,6 +1,8 @@
+/* This file defines some basic smoke tests for cross compilation.
+*/
 
-{ # The platforms for which we build Nixpkgs.
-  supportedSystems ? [ builtins.currentSystem ]
+{ # The platforms *from* which we cross compile.
+  supportedSystems ? [ "x86_64-linux" "x86_64-darwin" ]
 , # Strip most of attributes when evaluating to spare memory usage
   scrubJobs ? true
 }:
@@ -10,7 +12,7 @@ with import ./release-lib.nix { inherit supportedSystems scrubJobs; };
 let
   inherit (pkgs) lib;
 
-  nativePlatforms = linux;
+  nativePlatforms = all;
 
   /* Basic list of packages to cross-build */
   basicCrossDrv = {
