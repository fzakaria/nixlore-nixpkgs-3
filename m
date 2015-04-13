From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Make the pkgs use lib instead of lib64.
Date: Mon, 13 Apr 2015 15:35:09 +0000
Message-ID: <7361.patch.4528c587d543@nixpkgs.nixlore.dev>
In-Reply-To: <7361@nixpkgs.nixlore.dev>
References: <7361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7361/commits/4528c587d5439142a3b3999a1a2c9ba97e53abeb
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zita-dpl1/default.nix       | 1 +
 pkgs/development/libraries/libclthreads/default.nix | 1 +
 pkgs/development/libraries/libclxclient/default.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/zita-dpl1/default.nix b/pkgs/applications/audio/zita-dpl1/default.nix
index 4ad75b0557ae..bfba91b9133c 100644
--- a/pkgs/applications/audio/zita-dpl1/default.nix
+++ b/pkgs/applications/audio/zita-dpl1/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i rotary.h
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i mainwin.h
     sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i png2img.*
+    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
   '';
 
   preBuild = ''
diff --git a/pkgs/development/libraries/libclthreads/default.nix b/pkgs/development/libraries/libclthreads/default.nix
index 66369336dfe3..ddfc297f6545 100644
--- a/pkgs/development/libraries/libclthreads/default.nix
+++ b/pkgs/development/libraries/libclthreads/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
     sed -e "s@/usr/local@$out@" -i Makefile
     sed -e "s@/usr/bin/install@install@" -i Makefile
     sed -e "s@/sbin/ldconfig@ldconfig@" -i Makefile
+    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
   '';
 
   meta = {
diff --git a/pkgs/development/libraries/libclxclient/default.nix b/pkgs/development/libraries/libclxclient/default.nix
index 52043a105135..2d460bdb1a00 100644
--- a/pkgs/development/libraries/libclxclient/default.nix
+++ b/pkgs/development/libraries/libclxclient/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     sed -e "s@/usr/local@$out@" -i Makefile
     sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i clxclient.h
     sed -e "s@ldconfig@@" -i Makefile
+    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
   '';
 
   fixupPhase = ''
