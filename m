From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: 1.9-4 -> 2.3
Date: Fri, 09 Mar 2018 16:16:15 +0000
Message-ID: <36662.patch.4fc46e494b6c@nixpkgs.nixlore.dev>
In-Reply-To: <36662@nixpkgs.nixlore.dev>
References: <36662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36662/commits/4fc46e494b6cc41c3001049072116e881e6f3f49
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin/picat -h` got 0 exit code
- ran `/nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin/picat --help` got 0 exit code
- found 2.3 with grep in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
- found 2.3 in filename of file in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
---
 pkgs/development/compilers/picat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
index 8ee904a6ed6c..f05e98f9496c 100644
--- a/pkgs/development/compilers/picat/default.nix
+++ b/pkgs/development/compilers/picat/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation {
-  name = "picat-1.9-4";
+  name = "picat-2.3";
 
   src = fetchurl {
     url = http://picat-lang.org/download/picat19_src.tar.gz;
-    sha256 = "0wvl95gf4pjs93632g4wi0mw1glzzhjp9g4xg93ll2zxggbxibli";
+    sha256 = "1l5vzsscpp6nds6ksn57vjkkpzznl5xh7x6idjfn7pyh8jjhp50g";
   };
 
   ARCH = if stdenv.system == "i686-linux" then "linux32"
