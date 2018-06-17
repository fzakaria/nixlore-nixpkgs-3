From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakasi: supports darwin
Date: Sun, 17 Jun 2018 03:56:29 +0000
Message-ID: <42121.patch.764491f654b1@nixpkgs.nixlore.dev>
In-Reply-To: <42121@nixpkgs.nixlore.dev>
References: <42121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42121/commits/764491f654b1808f39186fe0522d1034af24952d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/kakasi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/kakasi/default.nix b/pkgs/tools/text/kakasi/default.nix
index b6b647b43982..b0baeaab5f66 100644
--- a/pkgs/tools/text/kakasi/default.nix
+++ b/pkgs/tools/text/kakasi/default.nix
@@ -1,8 +1,10 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, libiconv }:
 
 stdenv.mkDerivation rec {
   name = "kakasi-2.3.6";
 
+  buildInputs = stdenv.lib.optional stdenv.isDarwin [ libiconv ];
+
   meta = with stdenv.lib; {
     description = "Kanji Kana Simple Inverter";
     longDescription = ''
@@ -12,7 +14,7 @@ stdenv.mkDerivation rec {
     '';
     homepage    = "http://kakasi.namazu.org/";
     license     = licenses.gpl2Plus;
-    platforms   = platforms.linux;
+    platforms   = platforms.unix;
   };
 
   src = fetchurl {
