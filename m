From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] fcitx-libpinyin: fix too greedy find-replace
Date: Thu, 07 Jun 2018 11:24:23 +0000
Message-ID: <41627.patch.b6d8df3174ec@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/b6d8df3174ec62ecb4cf514ed8e54b42cdd1ffd2
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/fcitx-engines/fcitx-libpinyin/default.nix   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/default.nix b/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/default.nix
index 2f3df84887e1..46fdc31e2221 100644
--- a/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFcitxSource, cmake, pkgconfig, fcitx, gettext, libpinyin, glib, pcre, dbus, qtwebengine, qtbase, fcitx-qt5 }:
+{ stdenv, fetchFcitxSource, fetchurl, cmake, pkgconfig, fcitx, gettext
+, libpinyin, glib, pcre, dbus, qtwebengine, qtbase, fcitx-qt5 }:
 
 stdenv.mkDerivation rec {
   pname = "fcitx-libpinyin";
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
 
   preBuild = let
     ZHUYIN_DATA_FILE_NAME = "model.text.20161206.tar.gz";
-    store_path = fetchFcitxSource {
+    store_path = fetchurl {
       url = "https://download.fcitx-im.org/data/${ZHUYIN_DATA_FILE_NAME}";
       sha256 = "017p11si1b7bkwx36xaybq5a9icq1pd7x1jbymqw92akfgjj8w2w";
     };
