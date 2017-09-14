From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zuki-themes: 3.24.2017-06-26 -> 3.24-2
Date: Thu, 14 Sep 2017 21:14:59 +0000
Message-ID: <29398.patch.d588ef58a8e4@nixpkgs.nixlore.dev>
In-Reply-To: <29398@nixpkgs.nixlore.dev>
References: <29398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29398/commits/d588ef58a8e44bc9f19864ae89c4a0ec8b80204a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to version 3.24-2, released on 2017 Aug 3

- Remove versions for GNOME 3.22 and 3.20. The version for 3.24 should
  work with them as well.
---
 pkgs/misc/themes/zuki/default.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/misc/themes/zuki/default.nix b/pkgs/misc/themes/zuki/default.nix
index cee459134991..3d0de843a91b 100644
--- a/pkgs/misc/themes/zuki/default.nix
+++ b/pkgs/misc/themes/zuki/default.nix
@@ -1,27 +1,14 @@
-{ stdenv, fetchFromGitHub, gnome3, gdk_pixbuf, gtk_engines, gtk-engine-murrine }:
+{ stdenv, fetchFromGitHub, gdk_pixbuf, gtk_engines, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
   name = "zuki-themes-${version}";
-  version = "${gnome3.version}.${date}";
-  date = {
-    "3.20" = "2017-05-03";
-    "3.22" = "2017-04-23";
-    "3.24" = "2017-06-26";
-  }."${gnome3.version}";
+  version = "3.24-2";
 
   src = fetchFromGitHub {
     owner = "lassekongo83";
     repo = "zuki-themes";
-    rev = {
-      "3.20" = "ce7ae498df7d5c81acaf48ed957b9f828356d58c";
-      "3.22" = "e97f2c3cf75b5205bc5ecd6072696327169fde5d";
-      "3.24" = "d25e0a2fb6e08ad107d8bb627451433362f2a830";
-    }."${gnome3.version}";
-    sha256 = {
-      "3.20" = "0na81q9mc8kwn9m04kkcchrdr67087dqf3q155imhjgqrxjhh3w4";
-      "3.22" = "195v0d2sgqh92c104xqm00p68yxp6kzp5mzx8q7s36bdv9p972q4";
-      "3.24" = "0z5swi5aah3s4yinfglh491qydxgjkqwf6zxyz7k9c1d7lrvj3ww";
-    }."${gnome3.version}";
+    rev = "v${version}";
+    sha256 = "1js92qq1zi3iq40nl6n0m52hhhn9ql9i7y8ycg8vw3w0v8xyb4km";
   };
 
   buildInputs = [ gdk_pixbuf gtk_engines gtk-engine-murrine ];
