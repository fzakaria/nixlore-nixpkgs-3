From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus-libpinyin: 1.7.4 -> 1.8.0
Date: Sat, 01 Oct 2016 02:31:29 +0000
Message-ID: <19112.patch.d06566e09029@nixpkgs.nixlore.dev>
In-Reply-To: <19112@nixpkgs.nixlore.dev>
References: <19112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19112/commits/d06566e09029a3143c9c365922adf0c7fbd39120
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-libpinyin/default.nix   | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 1cb849fa09b1..799d66aac9b2 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -1,29 +1,31 @@
-{ stdenv, fetchurl, intltool, pkgconfig, sqlite, libpinyin, db
+{ stdenv, fetchFromGitHub, autoreconfHook
+, intltool, pkgconfig, sqlite, libpinyin, db
 , ibus, glib, gtk3, python3, pygobject3
 }:
 
 stdenv.mkDerivation rec {
   name = "ibus-libpinyin-${version}";
-  version = "1.7.4";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner  = "libpinyin";
+    repo   = "ibus-libpinyin";
+    rev    = version;
+    sha256 = "1d85kzlhav0ay798i88yqyrjbkv3y7w2aiadpmcjgscyd5ccsnnz";
+  };
+
+  buildInputs = [ ibus glib sqlite libpinyin python3 gtk3 db ];
+  nativeBuildInputs = [ autoreconfHook intltool pkgconfig ];
+
+  postAutoreconf = ''
+    intltoolize
+  '';
 
   meta = with stdenv.lib; {
     isIbusEngine = true;
     description  = "IBus interface to the libpinyin input method";
-    homepage     = https://github.com/libpinyin/ibus-libpinyin;
     license      = licenses.gpl2;
+    maintainers  = with maintainers; [ ericsagnes ];
     platforms    = platforms.linux;
   };
-
-  #configureFlags = "--with-anthy-zipcode=${anthy}/share/anthy/zipcode.t";
-
-  buildInputs = [
-  ibus glib sqlite libpinyin python3 gtk3 db
-  ];
-
-  nativeBuildInputs = [ intltool pkgconfig ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/libpinyin/ibus-libpinyin/ibus-libpinyin-${version}.tar.gz";
-    sha256 = "c2085992f76ca669ebe4b7e7c0170433bbfb61f764f8336b3b17490b9fb1c334";
-  };
 }
