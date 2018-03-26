From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GHCJS: Bump GHCJS 8.0 branch
Date: Mon, 26 Mar 2018 05:20:44 +0000
Message-ID: <37843.patch.c021864d7591@nixpkgs.nixlore.dev>
In-Reply-To: <37843@nixpkgs.nixlore.dev>
References: <37843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37843/commits/c021864d7591ed9028ee6e013eae83a111dfe547
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/head.nix  | 6 +++---
 pkgs/development/compilers/ghcjs/shims.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/head.nix b/pkgs/development/compilers/ghcjs/head.nix
index 84eb2d8bd0da..5385e76e9700 100644
--- a/pkgs/development/compilers/ghcjs/head.nix
+++ b/pkgs/development/compilers/ghcjs/head.nix
@@ -1,15 +1,15 @@
 { fetchgit, fetchFromGitHub, bootPkgs, cabal-install }:
 
 bootPkgs.callPackage ./base.nix {
-  version = "0.2.020170323";
+  version = "0.2.120171220";
 
   inherit bootPkgs cabal-install;
 
   ghcjsSrc = fetchFromGitHub {
     owner = "ghcjs";
     repo = "ghcjs";
-    rev = "2b3759942fb5b2fc1a58d314d9b098d4622fa6b6";
-    sha256 = "15asapg0va8dvcdycsx8dgk4xcpdnhml4h31wka6vvxf5anzz8aw";
+    rev = "665624644d5d476f9e4e4c89a2717b9d84151e39";
+    sha256 = "1ar8x86h7qy7hk1gckv8vbmc2abqyj7ma1mk1ndbyja83bvqaxs4";
   };
   ghcjsBootSrc = fetchgit {
     url = git://github.com/ghcjs/ghcjs-boot.git;
diff --git a/pkgs/development/compilers/ghcjs/shims.nix b/pkgs/development/compilers/ghcjs/shims.nix
index fa706699449a..d713a5a2b4dd 100644
--- a/pkgs/development/compilers/ghcjs/shims.nix
+++ b/pkgs/development/compilers/ghcjs/shims.nix
@@ -2,6 +2,6 @@
 fetchFromGitHub {
   owner = "ghcjs";
   repo = "shims";
-  rev = "b97015229c58eeab7c1d0bb575794b14a9f6efca";
-  sha256 = "1p5adkqvmb1gsv9hnn3if0rdpnaq3v9a1zkfdy282yw05jaaaggz";
+  rev = "d3c579d05154a23fd4ea5f6ecf622ae5df129167";
+  sha256 = "0zm6ihpxgzvrpzlw2qybb7j2ylqg6wcm4jkr9aak0h42kq61p945";
 }
