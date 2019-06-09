From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nkf: 2.1.4 -> 2.1.5
Date: Sun, 09 Jun 2019 05:00:20 +0000
Message-ID: <62878.patch.ed33d193cdbd@nixpkgs.nixlore.dev>
In-Reply-To: <62878@nixpkgs.nixlore.dev>
References: <62878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62878/commits/ed33d193cdbd48e285f972ab7dc7867e67b38b22
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/nkf/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/text/nkf/default.nix b/pkgs/tools/text/nkf/default.nix
index fd38466ce440..8a314d448439 100644
--- a/pkgs/tools/text/nkf/default.nix
+++ b/pkgs/tools/text/nkf/default.nix
@@ -1,19 +1,19 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "nkf-${version}";
-  version = "2.1.4";
+  pname = "nkf";
+  version = "2.1.5";
 
   src = fetchurl {
-    url = "mirror://osdn/nkf/64158/${name}.tar.gz";
-    sha256 = "b4175070825deb3e98577186502a8408c05921b0c8ff52e772219f9d2ece89cb";
+    url = "mirror://osdn/nkf/70406/${pname}-${version}.tar.gz";
+    sha256 = "0i5dbcb9aipwr8ym4mhvgf1in3frl6y8h8x96cprz9s7b11xz9yi";
   };
 
-  makeFlags = "prefix=\${out}";
+  makeFlags = [ "prefix=$(out)" ];
 
   meta = {
     description = "Tool for converting encoding of Japanese text";
-    homepage = http://sourceforge.jp/projects/nkf/;
+    homepage = "https://nkf.osdn.jp/";
     license = stdenv.lib.licenses.zlib;
     platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.auntie ];
