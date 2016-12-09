From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roboto: 2.134 -> 2.135
Date: Fri, 09 Dec 2016 12:17:52 +0000
Message-ID: <21019.patch.e9a5680eb717@nixpkgs.nixlore.dev>
In-Reply-To: <21019@nixpkgs.nixlore.dev>
References: <21019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21019/commits/e9a5680eb7175934eef8cd0046fb77083da1ef2e
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/roboto/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/roboto/default.nix b/pkgs/data/fonts/roboto/default.nix
index 711cca5b1641..e0d2545973bb 100644
--- a/pkgs/data/fonts/roboto/default.nix
+++ b/pkgs/data/fonts/roboto/default.nix
@@ -2,18 +2,18 @@
 
 stdenv.mkDerivation rec {
   name = "roboto-${version}";
-  version = "2.134";
+  version = "2.135";
 
   src = fetchurl {
     url = "https://github.com/google/roboto/releases/download/v${version}/roboto-unhinted.zip";
-    sha256 = "1l033xc2n4754gwakxshh5235cnrnzy7q6zsp5zghn8ib0gdp5rb";
+    sha256 = "1ndlh36bcx4mhi58sxfx6ywbib586brh6s5sk3jyji78h1i7j8zr";
   };
 
   nativeBuildInputs = [ unzip ];
 
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
-    cp -a * $out/share/fonts/truetype/
+    cp -a *.ttf $out/share/fonts/truetype/
   '';
 
   meta = {
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
       Material Design.
     '';
     license = stdenv.lib.licenses.asl20;
-    maintainers = [ stdenv.lib.maintainers.romildo ];
     platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
   };
 }
