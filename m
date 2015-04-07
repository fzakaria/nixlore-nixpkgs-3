From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktorrent: Fix build on Darwin
Date: Tue, 07 Apr 2015 02:10:36 +0000
Message-ID: <7225.patch.ead57bf463ff@nixpkgs.nixlore.dev>
In-Reply-To: <7225@nixpkgs.nixlore.dev>
References: <7225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7225/commits/ead57bf463ffb13132db13d8e7eeb18f4b88af25
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #2676
---
 pkgs/tools/misc/mktorrent/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/mktorrent/default.nix b/pkgs/tools/misc/mktorrent/default.nix
index 3200c7016b66..c62bd45fef8d 100644
--- a/pkgs/tools/misc/mktorrent/default.nix
+++ b/pkgs/tools/misc/mktorrent/default.nix
@@ -8,8 +8,9 @@ stdenv.mkDerivation {
     sha256 = "17qi3nfky240pq6qcmf5qg324mxm83vk9r3nvsdhsvinyqm5d3kg";
   };
 
-  makeFlags = "CFLAGS=-lgcc_s USE_PTHREADS=1 USE_OPENSSL=1 USE_LONG_OPTIONS=1" +
-    stdenv.lib.optionalString stdenv.isi686 " USE_LARGE_FILES=1";
+  makeFlags = "USE_PTHREADS=1 USE_OPENSSL=1 USE_LONG_OPTIONS=1"
+    + stdenv.lib.optionalString stdenv.isi686 " USE_LARGE_FILES=1"
+    + stdenv.lib.optionalString stdenv.isLinux "CFLAGS=-lgcc_s";
 
   preInstall = ''
     installFlags=PREFIX=$out
@@ -21,7 +22,7 @@ stdenv.mkDerivation {
     homepage = http://mktorrent.sourceforge.net/;
     license = stdenv.lib.licenses.gpl2Plus;
     description = "Command line utility to create BitTorrent metainfo files";
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; unix;
     maintainers = with stdenv.lib.maintainers; [viric];
   };
 }
