From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: fix postPatch phase for building on GPFS
Date: Sat, 06 Jan 2018 07:32:50 +0000
Message-ID: <33511.patch.c984d68827c7@nixpkgs.nixlore.dev>
In-Reply-To: <33511@nixpkgs.nixlore.dev>
References: <33511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33511/commits/c984d68827c766813f3ed664114505bd5f254321
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postPatch phase of the fontconfig expression performs patching of
src/fcobjshash.{gperf,h} files and performs "touch" to ensure the make
rule will not get triggered. Editing files in the right order seems to
be a more robust way to do both tasks.
---
 pkgs/development/libraries/fontconfig/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 9c4116c8f0ba..e06f5500073e 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -38,8 +38,7 @@ stdenv.mkDerivation rec {
   ];
   # additionally required for the glibc-2.25 patch; avoid requiring gperf
   postPatch = ''
-    sed s/CHAR_WIDTH/CHARWIDTH/g -i src/fcobjshash.{h,gperf}
-    touch src/*
+    sed s/CHAR_WIDTH/CHARWIDTH/g -i src/fcobjshash.{gperf,h}
   '';
 
   outputs = [ "bin" "dev" "lib" "out" ]; # $out contains all the config
