From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chkrootkit: 0.48 -> 0.50
Date: Mon, 07 Sep 2015 18:10:32 +0000
Message-ID: <9698.patch.d6673e845c27@nixpkgs.nixlore.dev>
In-Reply-To: <9698@nixpkgs.nixlore.dev>
References: <9698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9698/commits/d6673e845c271a77bdf5277d2f1fa195a9605b1b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chkrootkit/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/chkrootkit/default.nix b/pkgs/tools/security/chkrootkit/default.nix
index 73f7f8c9ae5e..36a203a7b507 100644
--- a/pkgs/tools/security/chkrootkit/default.nix
+++ b/pkgs/tools/security/chkrootkit/default.nix
@@ -1,16 +1,15 @@
 {stdenv, fetchurl}:
-  
+
 stdenv.mkDerivation {
-  name = "chkrootkit-0.48";
-  
+  name = "chkrootkit-0.50";
+
   src = fetchurl {
     url = ftp://ftp.pangeia.com.br/pub/seg/pac/chkrootkit.tar.gz;
-    sha256 = "1yzid6bw092nf8k83y1119kc4ns7r0l3zsfah5xal8kh19ad7cxl";
+    sha256 = "1ivclp7ixndacjmf7xgj8lfa6h7ihx44mzzsapqdvf0c5f9gqj4m";
   };
 
   installPhase = "
     mkdir -p $out/sbin
     cp check_wtmpx chkdirs chklastlog chkproc chkrootkit chkutmp chkwtmp ifpromisc strings-static $out/sbin
   ";
-  
 }
