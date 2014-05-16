From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] build mktorrent on darwin
Date: Fri, 16 May 2014 23:30:35 +0000
Message-ID: <2672.patch.5f2a1a47c4f5@nixpkgs.nixlore.dev>
In-Reply-To: <2672@nixpkgs.nixlore.dev>
References: <2672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2672/commits/5f2a1a47c4f51936ec5905f8f1583e443bfffd57
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mktorrent/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/mktorrent/default.nix b/pkgs/tools/misc/mktorrent/default.nix
index f177e9e84c28..97cac1b077aa 100644
--- a/pkgs/tools/misc/mktorrent/default.nix
+++ b/pkgs/tools/misc/mktorrent/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, openssl}:
+{stdenv, fetchurl, openssl, gcc}:
 
 stdenv.mkDerivation {
   name = "mktorrent-1.0";
@@ -8,20 +8,24 @@ stdenv.mkDerivation {
     sha256 = "17qi3nfky240pq6qcmf5qg324mxm83vk9r3nvsdhsvinyqm5d3kg";
   };
 
-  makeFlags = "CFLAGS=-lgcc_s USE_PTHREADS=1 USE_OPENSSL=1 USE_LONG_OPTIONS=1" +
+  makeFlags = "USE_PTHREADS=1 USE_OPENSSL=1 USE_LONG_OPTIONS=1" +
     stdenv.lib.optionalString stdenv.isi686 " USE_LARGE_FILES=1";
 
+  preBuild = ''
+    makeFlagsArray=(LDFLAGS=$(cat ${gcc}/nix-support/gcc-ldflags));
+  '';
+
   preInstall = ''
     installFlags=PREFIX=$out
   '';
 
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl gcc ];
 
   meta = {
     homepage = http://mktorrent.sourceforge.net/;
     license = "GPLv2+";
     description = "Command line utility to create BitTorrent metainfo files";
-    platforms = with stdenv.lib.platforms; linux;
+    # platforms = with stdenv.lib.platforms; linux;
     maintainers = with stdenv.lib.maintainers; [viric];
   };
 }
