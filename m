From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimreader: update for using tntnet-2.2.1 ?
Date: Sat, 08 Oct 2016 06:53:14 +0000
Message-ID: <17815.c252407608@nixpkgs.nixlore.dev>
In-Reply-To: <17815@nixpkgs.nixlore.dev>
References: <17815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17815#issuecomment-252407608
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about the following version?
It is effectively the same as your version, but allows to apply updates from wikimedia zimreader
 (if there any) and makes the transparently what you fork changes.
``` patch
From a722c28cce265518abb575fa1dc3c633c4de38c1 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@higgsboson.tk>
Date: Sat, 8 Oct 2016 08:49:11 +0200
Subject: [PATCH] zimreader: use patch instead of fork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@higgsboson.tk>
---
 pkgs/tools/text/zimreader/default.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/text/zimreader/default.nix b/pkgs/tools/text/zimreader/default.nix
index af98b3a..449b1e9 100644
--- a/pkgs/tools/text/zimreader/default.nix
+++ b/pkgs/tools/text/zimreader/default.nix
@@ -1,18 +1,25 @@
-{ stdenv, fetchgit, fetchurl, automake, autoconf, libtool
+{ stdenv, fetchFromGitHub, fetchpatch, automake, autoconf, libtool
 , zlib, openssl, zip, zimlib, cxxtools, tntnet
 }:

 stdenv.mkDerivation rec {
-  name = "zimreader-${version}";
-  version = "20150710";
+  name = "zimreader-0.92";

-  src = fetchgit {
-    url = https://github.com/juliendehos/openzim.git;
-    rev = "3ee5f11eaa811284d340451e6f466529c00f6ef2";
-    sha256 = "1lx27jh2y1dwv7ksdb212573nkikvl3aqpqbb9wnjxnk6jw9vl00";
+  src = fetchFromGitHub {
+    owner = "wikimedia";
+    repo = "openzim";
+    rev = "r1.3"; # there multiple tools with different version in the repo
+    sha256 = "0x529137rxy6ld64xqa6xmn93121ripxvkf3sc7hv3wg6km182sw";
   };
-  # This url is a fork of https://gerrit.wikimedia.org/r/p/openzim.git
-  # which patches zimreader for tntnet-2.2.1. 
+
+  patchFlags = "-p2";
+  patches = [
+    (fetchpatch {
+      name = "zimreader_tntnet221.patch";
+      url = "https://github.com/wikimedia/openzim/compare/r1.3...juliendehos:3ee5f11eaa811284d340451e6f466529c00f6ef2.patch";
+      sha256 = "0rc5n20svyyndqh7hsynjyblfraphgi0f6khw6f5jq89w9i1j1hd";
+    })
+  ];

   enableParallelBuilding = true;
   buildInputs = [ automake autoconf libtool zimlib cxxtools tntnet ];
-- 
2.10.0

```
