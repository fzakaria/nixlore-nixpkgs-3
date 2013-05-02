From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update isync to 1.0.6
Date: Thu, 02 May 2013 16:17:00 +0000
Message-ID: <497.patch.01286f839015@nixpkgs.nixlore.dev>
In-Reply-To: <497@nixpkgs.nixlore.dev>
References: <497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497/commits/01286f83901587a0b3f0025da460ddd821fdbe21
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/isync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index aca9b47195d3..9587dfee613b 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -1,11 +1,11 @@
 { fetchurl, stdenv, openssl, pkgconfig, db4 }:
 
 stdenv.mkDerivation rec {
-  name = "isync-1.0.4";
+  name = "isync-1.0.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/isync/isync-1.0.4.tar.gz";
-    sha256 = "1xmgzypl5a3i0fz1ca55vfbs5mv2l9icwf2gk8rvlbwrkn2wid68";
+    url = "mirror://sourceforge/isync/${name}.tar.gz";
+    sha256 = "0bv3hw6mc9xi55q6lpyz1w3dyrk6rlxa8ny2x1b44mrnbrx7chz5";
   };
 
   patches = [ ./isync-recursice-imap.patch ]; # usefull patch to enable subfolders listing
