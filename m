From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Actually make it work on 64 bit,
Date: Mon, 13 Apr 2015 15:35:10 +0000
Message-ID: <7361.patch.c58ec3f026c8@nixpkgs.nixlore.dev>
In-Reply-To: <7361@nixpkgs.nixlore.dev>
References: <7361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7361/commits/c58ec3f026c8d3656d46c796e2fd36159058a16d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch provided and tested by @cillianderoiste
---
 pkgs/applications/audio/zita-dpl1/default.nix       | 2 +-
 pkgs/development/libraries/libclthreads/default.nix | 2 +-
 pkgs/development/libraries/libclxclient/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/zita-dpl1/default.nix b/pkgs/applications/audio/zita-dpl1/default.nix
index bfba91b9133c..15ba87493b6e 100644
--- a/pkgs/applications/audio/zita-dpl1/default.nix
+++ b/pkgs/applications/audio/zita-dpl1/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i rotary.h
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i mainwin.h
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i png2img.*
-    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
+    sed -e "s@SUFFIX :=.*@SUFFIX =@" -i Makefile
   '';
 
   preBuild = ''
diff --git a/pkgs/development/libraries/libclthreads/default.nix b/pkgs/development/libraries/libclthreads/default.nix
index ddfc297f6545..8dd8ea3309fb 100644
--- a/pkgs/development/libraries/libclthreads/default.nix
+++ b/pkgs/development/libraries/libclthreads/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sed -e "s@/usr/local@$out@" -i Makefile
     sed -e "s@/usr/bin/install@install@" -i Makefile
     sed -e "s@/sbin/ldconfig@ldconfig@" -i Makefile
-    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
+    sed -e "s@SUFFIX :=.*@SUFFIX =@" -i Makefile
   '';
 
   meta = {
diff --git a/pkgs/development/libraries/libclxclient/default.nix b/pkgs/development/libraries/libclxclient/default.nix
index 2d460bdb1a00..82d73136e8e6 100644
--- a/pkgs/development/libraries/libclxclient/default.nix
+++ b/pkgs/development/libraries/libclxclient/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sed -e "s@/usr/local@$out@" -i Makefile
     sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i clxclient.h
     sed -e "s@ldconfig@@" -i Makefile
-    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
+    sed -e "s@SUFFIX :=.*@SUFFIX =@" -i Makefile
   '';
 
   fixupPhase = ''
