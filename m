From: "yawnt" <me@yawnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdk: refactor install phase, avoid deleting source files needed for IDE support
Date: Mon, 02 May 2016 08:19:03 +0000
Message-ID: <15155.patch.84df0ba64c75@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155/commits/84df0ba64c7571b98b7ef7a9624f684c11569065
X-GitHub-Login: yawnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/oraclejdk/jdk-linux-base.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index a18ffcbf3d4b..f7bc2afcc4cf 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -103,7 +103,8 @@ let result = stdenv.mkDerivation rec {
       mv $sourceRoot $out
     fi
 
-    for file in $out/*
+    shopt -s extglob
+    for file in $out/!(*src.zip)
     do
       if test -f $file ; then
         rm $file
