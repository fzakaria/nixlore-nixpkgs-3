From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustc: 1.15.1 -> 1.16.0
Date: Mon, 20 Mar 2017 21:34:04 +0000
Message-ID: <24141.patch.e8aed0d1162f@nixpkgs.nixlore.dev>
In-Reply-To: <24141@nixpkgs.nixlore.dev>
References: <24141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24141/commits/e8aed0d1162f389cb0bec559b1495fef6c8be733
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo: 1.16.0 -> 1.17.0

rust-bootstrap: 1.14.0 -> 1.15.1
---
 pkgs/development/compilers/rust/bootstrap.nix | 10 +++++-----
 pkgs/development/compilers/rust/default.nix   | 14 +++++++-------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
index 91660dcc5b33..698ad26b9ee9 100644
--- a/pkgs/development/compilers/rust/bootstrap.nix
+++ b/pkgs/development/compilers/rust/bootstrap.nix
@@ -17,13 +17,13 @@ let
   # fetch hashes by running `print-hashes.sh 1.14.0`
   bootstrapHash =
     if stdenv.system == "i686-linux"
-    then "8d5c75728b44468216f99651dfae9d60ae0696a77105dd2b02942d75f3256840"
+    then "a93436b969d19a6576aac5264ff5b58cbbdf3514f15c34146a274c2586f7e052"
     else if stdenv.system == "x86_64-linux"
-    then "c71325cfea1b6f0bdc5189fa4c50ff96f828096ff3f7b5056367f9685d6a4d04"
+    then "b1e7c818a3cc8b010932f0efc1cf0ede7471958310f808d543b6e32d2ec748e7"
     else if stdenv.system == "i686-darwin"
-    then "fe1b3d67329a22d67e3b8db8858a43022e2e746dde60ef4a2db3f2cac16ea9bd"
+    then "dd993432a495a46408b5b2e40cb878d8d533a47385d2c477e3dc99092226709c"
     else if stdenv.system == "x86_64-darwin"
-    then "3381341524b0184da5ed2cdcddc2a25e2e335e87f1cf676f64d98ee5e6479f20"
+    then "38606e464b31a778ffa7d25d490a9ac53b472102bad8445b52e125f63726ac64"
     else throw "missing bootstrap hash for platform ${stdenv.system}";
 
   needsPatchelf = stdenv.isLinux;
@@ -33,7 +33,7 @@ let
      sha256 = bootstrapHash;
   };
 
-  version = "1.14.0";
+  version = "1.15.1";
 in
 
 rec {
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 91d7cda1c00a..5d5cc912029f 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -6,12 +6,12 @@ let
 in
 rec {
   rustc = callPackage ./rustc.nix {
-    shortVersion = "1.15.1";
+    shortVersion = "1.16.0";
     isRelease = true;
     forceBundledLLVM = false;
     configureFlags = [ "--release-channel=stable" ];
-    srcRev = "021bd294c039bd54aa5c4aa85bcdffb0d24bc892";
-    srcSha = "1dp7cjxj8nv960jxkq3p18agh9bpfb69ac14x284jmhwyksim3y7";
+    srcRev = "30cf806ef8881c41821fbd43e5cf3699c5290c16";
+    srcSha = "184qd2mfjpf68jqgc8hjqg62yyy01haf7ircz9xahjnywz7d4paq";
 
     patches = [
       ./patches/darwin-disable-fragile-tcp-tests.patch
@@ -24,10 +24,10 @@ rec {
   };
 
   cargo = callPackage ./cargo.nix rec {
-    version = "0.16.0";
-    srcRev = "6e0c18cccc8b0c06fba8a8d76486f81a792fb420";
-    srcSha = "117ivvs9wz848mwf8bw797n10qpn77agd353z8b0hxgbxhpribya";
-    depsSha256 = "11s2xpgfhl4mb4wa2nk4mzsypr7m9daxxc7l0vraiz5cr77gk7qq";
+    version = "0.17.0";
+    srcRev = "f9e54817e53c7b9845cc7c1ede4c11e4d3e42e36";
+    srcSha = "0mvrd9xjv36hmfhmnvv0752qg218x6dxr02w3y2zi27b1kmav2c3";
+    depsSha256 = "12a7pbi0ixzycv6k7591b2aqp0wrczq87n8qcvdiipbw2llp2h9z";
 
     inherit rustc; # the rustc that will be wrapped by cargo
     inherit rustPlatform; # used to build cargo
