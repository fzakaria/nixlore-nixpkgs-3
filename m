From: "Shane Pearlman" <shanemikel1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] htmldoc: use stdenv.lib.optional instead of stdenv.lib.enable
Date: Sun, 19 Mar 2017 04:49:54 +0000
Message-ID: <24050.patch.fa9400f16f97@nixpkgs.nixlore.dev>
In-Reply-To: <24050@nixpkgs.nixlore.dev>
References: <24050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24050/commits/fa9400f16f9737ebb6cd1aec3a534a645db23fc7
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/htmldoc/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
index 0cd1343dd4b5..b9d5407c68de 100644
--- a/pkgs/tools/typesetting/htmldoc/default.nix
+++ b/pkgs/tools/typesetting/htmldoc/default.nix
@@ -14,8 +14,9 @@ stdenv.mkDerivation rec {
       + "/release-${version}/htmldoc-${version}-source.tar.gz";
     sha256 = "15x0xdf487j4i4gfap5yr83airxnbp2v4lxaz79a4s3iirrq39p0";
   };
-  buildInputs =
-    stdenv.lib.ifEnable stdenv.isDarwin [SystemConfiguration Foundation];
+  buildInputs = with stdenv;
+       lib.optional isDarwin SystemConfiguration
+    ++ lib.optional isDarwin Foundation;
 
   meta = with stdenv.lib; {
     description = "Converts HTML files to PostScript and PDF";
