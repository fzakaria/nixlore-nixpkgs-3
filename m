From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-56: patch upstream process fix
Date: Sun, 09 Sep 2018 22:59:58 +0000
Message-ID: <46452.patch.2943e1cb768e@nixpkgs.nixlore.dev>
In-Reply-To: <46452@nixpkgs.nixlore.dev>
References: <46452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46452/commits/2943e1cb768e2493fb54cd14d1825a87fa28e112
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index fb7d887bfe1f..c47e953df80e 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses, pcre }:
+{ stdenv, fetchurl, fetchpatch, ncurses, pcre }:
 
 let
   version = "5.6";
@@ -18,6 +18,13 @@ stdenv.mkDerivation {
     sha256 = "1vik7s3q5hvazvgw4jm4b90qlk6zcry0s314xw1liarspkd721g3";
   };
 
+  patches = [
+    (fetchpatch {
+      url = https://github.com/zsh-users/zsh/commit/0d5275c6b94e798e813092f37bd40429bd9b0f8b.patch;
+      sha256 = "0jair5rymyfhikzymyw8c070fyb5p7gsjxcqysmkq8q99d3g75r9";
+      excludes = [ "ChangeLog" ];
+    })
+  ];
   postPatch = ''
     sed -i -e 's,#include "builtin.pro",\0\n#include <math.h>,' Src/builtin.c
   '';
