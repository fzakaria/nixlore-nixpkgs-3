From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drop darwin support
Date: Mon, 30 Oct 2017 11:29:34 +0000
Message-ID: <30960.patch.062876e16e91@nixpkgs.nixlore.dev>
In-Reply-To: <30960@nixpkgs.nixlore.dev>
References: <30960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30960/commits/062876e16e912a6cafc889cc2ae077b07907ffea
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index 43937e429ae6..cecacd4af954 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl , skktools }:
+{ stdenv, fetchurl, skktools }:
 
 let
   # kana to kanji
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/skk-dev/dict;
     license = stdenv.lib.licenses.gpl2Plus;
     maintainers = with stdenv.lib.maintainers; [ yuriaisaka ];
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
+    platforms = with stdenv.lib.platforms; linux;
   };
 }
