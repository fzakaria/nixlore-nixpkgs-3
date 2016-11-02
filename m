From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memcached: 1.4.20 -> 1.4.32 for CVE-2016-8704, CVE-2016-8705, CVE-2016-8706
Date: Wed, 02 Nov 2016 10:23:23 +0000
Message-ID: <20079.patch.123adfc6422c@nixpkgs.nixlore.dev>
In-Reply-To: <20079@nixpkgs.nixlore.dev>
References: <20079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20079/commits/123adfc6422ce7e2f590a8f8ebb2808f470de35d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lwn.net/Vulnerabilities/705214/
---
 pkgs/servers/memcached/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/memcached/default.nix b/pkgs/servers/memcached/default.nix
index 72b12d5aad5c..f987c970e60c 100644
--- a/pkgs/servers/memcached/default.nix
+++ b/pkgs/servers/memcached/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, cyrus_sasl, libevent}:
 
 stdenv.mkDerivation rec {
-  name = "memcached-1.4.20";
+  name = "memcached-1.4.32";
 
   src = fetchurl {
     url = "http://memcached.org/files/${name}.tar.gz";
-    sha256 = "0620llasj8xgffk6hk2ml15z0c5i34455wwg60i1a2zdir023l95";
+    sha256 = "0pc77l64lqxs7m68lv526ll9l001ng3cnrzszg8krdxvbz6rmfsl";
   };
 
   buildInputs = [cyrus_sasl libevent];
