From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oraclejdk: do not strip regular files from install dir.
Date: Wed, 24 Sep 2014 11:52:09 +0000
Message-ID: <4255.patch.a96fc0148530@nixpkgs.nixlore.dev>
In-Reply-To: <4255@nixpkgs.nixlore.dev>
References: <4255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4255/commits/a96fc0148530acbdfffcd744f0dd651c13259266
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it removes src.zip, while those additional readme and license files won't harm anyone.
---
 .../compilers/oraclejdk/jdk-linux-base.nix       | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index 657d18070e96..b5bad3b4e610 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -103,22 +103,6 @@ let result = stdenv.mkDerivation rec {
       mv $sourceRoot $out
     fi
 
-    for file in $out/*
-    do
-      if test -f $file ; then
-        rm $file
-      fi
-    done
-
-    if test -n "$installjdk"; then
-      for file in $out/jre/*
-      do
-        if test -f $file ; then
-          rm $file
-        fi
-      done
-    fi
-
     # construct the rpath
     rpath=
     for i in $libraries; do
