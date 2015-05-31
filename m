From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snort: Fix version (download error)
Date: Sun, 31 May 2015 15:04:16 +0000
Message-ID: <8089.patch.9083c105eb0e@nixpkgs.nixlore.dev>
In-Reply-To: <8089@nixpkgs.nixlore.dev>
References: <8089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8089/commits/9083c105eb0e1e25a45a6d46274d4e5a1459ddd1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ids/snort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ids/snort/default.nix b/pkgs/applications/networking/ids/snort/default.nix
index 257b676686b5..eff897d4a84a 100644
--- a/pkgs/applications/networking/ids/snort/default.nix
+++ b/pkgs/applications/networking/ids/snort/default.nix
@@ -1,13 +1,13 @@
 {stdenv, fetchurl, libpcap, pcre, libdnet, daq, zlib, flex, bison}:
 
 stdenv.mkDerivation rec {
-  version = "2.9.7.2";
+  version = "2.9.7.3";
   name = "snort-${version}";
   
   src = fetchurl {
     name = "${name}.tar.gz";
     url = "http://www.snort.org/downloads/snort/${name}.tar.gz";
-    sha256 = "1gmlrh9ygpd5h6nnrr4090wk5n2yq2yrvwi7q6xbm6lxj4rcamyv";
+    sha256 = "0af2dkk122wzbba336v5y9l078nrfqy7gv5yl93lkicgi0xn3hwc";
   };
   
   buildInputs = [ libpcap pcre libdnet daq zlib flex bison ];
