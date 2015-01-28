From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gnupatch: update from 2.7.1 to 2.7.3
Date: Wed, 28 Jan 2015 08:22:57 +0000
Message-ID: <6019.patch.969945beab9c@nixpkgs.nixlore.dev>
In-Reply-To: <6019@nixpkgs.nixlore.dev>
References: <6019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6019/commits/969945beab9c1f7a35225388f419e7ea2f5f9baa
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially fixes CVE-2015-1196.
---
 pkgs/tools/text/gnupatch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
index 7b38227cfcc1..138126cf4aaa 100644
--- a/pkgs/tools/text/gnupatch/default.nix
+++ b/pkgs/tools/text/gnupatch/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, ed }:
 
 stdenv.mkDerivation rec {
-  name = "patch-2.7.1";
+  name = "patch-2.7.3";
 
   src = fetchurl {
-    url = "mirror://gnu/patch/${name}.tar.gz";
-    sha256 = "1m9r83b5c154xnxbvgjg4lfff58xjapanj6dmmivqx1liik2hpy0";
+    url = "mirror://gnu/patch/${name}.tar.bz2";
+    sha256 = "0za8wh4lgjk8k9s0rd7y5gjid99126myrh3nkifpi4ny6rkj9xh2";
   };
 
   buildInputs = stdenv.lib.optional doCheck ed;
