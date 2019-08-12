From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warzone: 3.3.0_beta1 -> 3.3.0
Date: Mon, 12 Aug 2019 00:50:54 +0000
Message-ID: <66500.patch.3516b1ddc58a@nixpkgs.nixlore.dev>
In-Reply-To: <66500@nixpkgs.nixlore.dev>
References: <66500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66500/commits/3516b1ddc58a7c22f48d8a5136e6ea9030fde746
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/warzone2100/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/warzone2100/default.nix b/pkgs/games/warzone2100/default.nix
index b9c310f8296a..d99a7c44240e 100644
--- a/pkgs/games/warzone2100/default.nix
+++ b/pkgs/games/warzone2100/default.nix
@@ -13,13 +13,12 @@ let
 in
 
 mkDerivation rec {
-  name = "${pname}-${main}_${sub}";
-  main = "3.3.0";
-  sub  = "beta1";
+  inherit pname;
+  version  = "3.3.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/releases/${main}/${name}.tar.xz";
-    sha256 = "1jnc334ps88v14cbkp499kk7ini7mbrs1xsz7d04y0w238q407zn";
+    url = "mirror://sourceforge/${pname}/releases/${version}/${pname}-${version}_src.tar.xz";
+    sha256 = "1s0n67rh32g0bgq72p4qzkcqjlw58gc70r4r6gl9k90pil9chj6c";
   };
 
   buildInputs = [
