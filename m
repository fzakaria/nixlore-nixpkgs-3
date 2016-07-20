From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] libndp: 1.5 -> 1.6 (security)
Date: Wed, 20 Jul 2016 18:53:56 +0000
Message-ID: <17128.patch.8beb0163a4fd@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/8beb0163a4fdb6889ce9d7077db0a940897a4a61
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE-2016-3698.

See https://lwn.net/Articles/688591/.
---
 pkgs/development/libraries/libndp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libndp/default.nix b/pkgs/development/libraries/libndp/default.nix
index c32e6999ecf9..888fe423b47c 100644
--- a/pkgs/development/libraries/libndp/default.nix
+++ b/pkgs/development/libraries/libndp/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "libndp-1.5";
+  name = "libndp-1.6";
 
   src = fetchurl {
     url = "http://libndp.org/files/${name}.tar.gz";
-    sha256 = "15f743hjc7yy2sv3hzvfc27s1gny4mh5aww59vn195fff2midwgs";
+    sha256 = "03mczwrxqbp54msafxzzyhaazkvjdwm2kipjkrb5xg8kw22glz8c";
   };
 
   meta = with stdenv.lib; {
@@ -16,4 +16,4 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21;
   };
 
-}
\ No newline at end of file
+}
