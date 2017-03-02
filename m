From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: 1.9.20150430 -> 2.0.20161216
Date: Thu, 02 Mar 2017 00:48:04 +0000
Message-ID: <23367.patch.9d30abf7b201@nixpkgs.nixlore.dev>
In-Reply-To: <23367@nixpkgs.nixlore.dev>
References: <23367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23367/commits/9d30abf7b201b6144883815fccf904e83555334b
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/miniupnpc/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index e5b6ea396fe4..42fe2db7a4ea 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -1,23 +1,21 @@
 { stdenv, fetchurl }:
 
-let version = "1.9.20150430"; in
 stdenv.mkDerivation rec {
   name = "miniupnpc-${version}";
+  version = "2.0.20161216";
 
   src = fetchurl {
     url = "http://miniupnp.free.fr/files/download.php?file=${name}.tar.gz";
-    sha256 = "0ivnvzla0l2pzmy8s0j8ss0fnpsii7z9scvyl4a13g9k911hgmvn";
-    name = "${name}.tar.gz";
-  };
+    sha256 = "0gpxva9jkjvqwawff5y51r6bmsmdhixl3i5bmzlqsqpwsq449q81";
+   };
 
-  patches = stdenv.lib.optional stdenv.isFreeBSD ./freebsd.patch;
+   patches = stdenv.lib.optional stdenv.isFreeBSD ./freebsd.patch;
 
-  doCheck = !stdenv.isFreeBSD;
+   doCheck = !stdenv.isFreeBSD;
 
   installFlags = "PREFIX=$(out) INSTALLPREFIX=$(out)";
 
   meta = {
-    inherit version;
     homepage = http://miniupnp.free.fr/;
     description = "A client that implements the UPnP Internet Gateway Device (IGD) specification";
     platforms = with stdenv.lib.platforms; linux ++ freebsd;
