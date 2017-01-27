From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move libiconv dep to darwin only
Date: Fri, 27 Jan 2017 07:02:57 +0000
Message-ID: <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
In-Reply-To: <22196@nixpkgs.nixlore.dev>
References: <22196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22196/commits/a1065c782c586686d10b3b0fd8a11f042cde804d
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pstoedit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
index 784bed8742bd..170dfdac2b6b 100644
--- a/pkgs/tools/graphics/pstoedit/default.nix
+++ b/pkgs/tools/graphics/pstoedit/default.nix
@@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp libiconv ] 
+  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp ] 
   ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    ApplicationServices
+    libiconv ApplicationServices
   ]);
 
   meta = with stdenv.lib; {
