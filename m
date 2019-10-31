From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Update default.nix
Date: Thu, 31 Oct 2019 20:29:29 +0000
Message-ID: <72385.patch.62aa45cddcb1@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/62aa45cddcb1ec201283a2026031fc6b1a2d850e
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove commented out code (version 11)
---
 pkgs/development/compilers/sapmachine/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index ebc6101337d7..18091d1b4fab 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -2,12 +2,9 @@
 
 let
   version = "13.0.1";
-  #version = "11.0.5";
 
   sha256_linux = "21b2a4d3d80bb8434235e9416d347967ca4714e1c54e49136e739b8447c87e56";
   sha256_darwin = "f0111c1cba6d1b1042724df7d28f2a274981bd90fbfe6c940ca5cc9ceddd8825";
-#  sha256_linux = "f8b849bbd044acfd38972987305bd4c8bf5706a794ec12b51f1ed747a492ca55";
-#  sha256_darwin = "31fcd79060ca5c62be9866450cf501361c0e478f3418c366a136f63a7a530059";
 
   platform = if stdenv.isDarwin then "osx" else "linux";
   sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
