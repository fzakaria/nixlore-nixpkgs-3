From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termite: v12 -> v13
Date: Tue, 19 Dec 2017 20:20:25 +0000
Message-ID: <32860.patch.8ad5fc46949a@nixpkgs.nixlore.dev>
In-Reply-To: <32860@nixpkgs.nixlore.dev>
References: <32860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32860/commits/8ad5fc46949a080c3032e75bde4b0419adbf8c5c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thestinger/termite/releases/tag/v13
---
 pkgs/applications/misc/termite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/termite/default.nix b/pkgs/applications/misc/termite/default.nix
index cf99304473c1..474177d2ea4a 100644
--- a/pkgs/applications/misc/termite/default.nix
+++ b/pkgs/applications/misc/termite/default.nix
@@ -3,14 +3,14 @@
 }:
 
 let
-  version = "12";
+  version = "13";
   termite = stdenv.mkDerivation {
     name = "termite-${version}";
 
     src = fetchgit {
       url = "https://github.com/thestinger/termite";
       rev = "refs/tags/v${version}";
-      sha256 = "0s6dyg3vcqk5qcx90bs24wdnd3p56rdjdcanx4pcxvp6ksjl61jz";
+      sha256 = "02cn70ygl93ghhkhs3xdxn5b1yadc255v3yp8cmhhyzsv5027hvj";
     };
 
     postPatch = "sed '1i#include <math.h>' -i termite.cc";
