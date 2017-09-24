From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] routino: fix data path
Date: Sun, 24 Sep 2017 23:07:09 +0000
Message-ID: <29755.patch.0395a0d10bd1@nixpkgs.nixlore.dev>
In-Reply-To: <29755@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755/commits/0395a0d10bd1a47db0592047a668b9334af60a4f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/routino/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
index 2629b8fd5d89..e3e174e0204a 100644
--- a/pkgs/tools/misc/routino/default.nix
+++ b/pkgs/tools/misc/routino/default.nix
@@ -1,18 +1,21 @@
 { stdenv, fetchurl, perl, zlib, bzip2 }:
 
 stdenv.mkDerivation rec {
-  name = "Routino-${version}";
+  name = "routino-${version}";
   version = "3.2";
 
   src = fetchurl {
-    url = "http://routino.org/download/routino-${version}.tgz";
+    url = "http://routino.org/download/${name}.tgz";
     sha256 = "0lkmpi8gn7qf40cx93jcp7nxa9dfwi1d6rjrhcqbdymszzm33972";
   };
 
   nativeBuildInputs = [ perl ];
+
   buildInputs = [ zlib bzip2 ];
 
-  installFlags = [ "prefix=$(out)" ];
+  outputs = [ "out" "doc" ];
+
+  makeFlags = [ "prefix=$(out)" ];
 
   meta = with stdenv.lib; {
     homepage = http://www.routino.org/;
