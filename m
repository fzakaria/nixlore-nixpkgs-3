From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upgrade to packer 0.7.1 bugfix patch
Date: Fri, 19 Sep 2014 18:32:58 +0000
Message-ID: <4171.patch.67398ca4ba01@nixpkgs.nixlore.dev>
In-Reply-To: <4171@nixpkgs.nixlore.dev>
References: <4171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4171/commits/67398ca4ba0158d321a2ee5b2a5dd384ae9d3b5b
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/packer/default.nix | 2 +-
 pkgs/development/tools/packer/deps.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 2d3d0259ac74..e80bc6bf1bb1 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, gox, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "packer-0.7.0";
+  name = "packer-0.7.1";
 
   src = import ./deps.nix {
     inherit stdenv lib fetchgit fetchhg fetchbzr fetchFromGitHub;
diff --git a/pkgs/development/tools/packer/deps.nix b/pkgs/development/tools/packer/deps.nix
index 4ece0c72cc92..c6079ebe4462 100644
--- a/pkgs/development/tools/packer/deps.nix
+++ b/pkgs/development/tools/packer/deps.nix
@@ -7,8 +7,8 @@ let
       src = fetchFromGitHub {
         owner = "mitchellh";
         repo = "packer";
-        rev = "3006be43766b0b538e10d1e355344d7996eeebfb";
-        sha256 = "0lkf2y5znic63b8f8qpgm3gsqhxxafk7aky5m9i8sr83508i5xxv";
+        rev = "a22f70f61f93db146a376ac0200e860535281fcb";
+        sha256 = "0h8ql955vr0mdkszyf9vrqif7bqqk162jxggnnfs4bfnhlqki1jb";
       };
     }
     {
