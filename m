From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] Update HAProxy 1.5-dev to stable 1.5.3. Fix hardcoded target platform.
Date: Wed, 27 Aug 2014 14:48:57 +0000
Message-ID: <3816.patch.6a61b38bfd54@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/6a61b38bfd54feb3be079309ddf3e2dc41c2bb6a
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/haproxy/1.5.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/1.5.nix b/pkgs/tools/networking/haproxy/1.5.nix
index 6c4fb3965fce..ea0d342d5c0a 100644
--- a/pkgs/tools/networking/haproxy/1.5.nix
+++ b/pkgs/tools/networking/haproxy/1.5.nix
@@ -1,19 +1,19 @@
 { stdenv, pkgs, fetchurl, openssl }:
 
 stdenv.mkDerivation rec {
-  version = "1.5-dev22";
+  version = "1.5.3";
   name = "haproxy-${version}";
 
   src = fetchurl {
-    url = "http://haproxy.1wt.eu/download/1.5/src/devel/${name}.tar.gz";
-    md5 = "980332c79ab0ffa908c77fafdf61b8cc";
+    url = "http://www.haproxy.org/download/1.5/src/${name}.tar.gz";
+    md5 = "e999a547d57445d5a5ab7eb6a06df9a1";
   };
 
   buildInputs = [ openssl ];
 
   # TODO: make it work on darwin/bsd as well
   preConfigure = ''
-    export makeFlags="TARGET=solaris PREFIX=$out USE_OPENSSL=1"
+    export makeFlags="${if stdenv.isSunOS then "TARGET=solaris" else ""} PREFIX=$out USE_OPENSSL=1"
   '';
 
   meta = {
