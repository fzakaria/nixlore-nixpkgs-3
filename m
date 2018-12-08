From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] make gawkextlib overridable, get rid of overrideAttrs in the definition
Date: Sat, 08 Dec 2018 09:27:44 +0000
Message-ID: <51721.patch.c6ecd0ccfd4c@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/c6ecd0ccfd4c24e24237320b2e045774685c3d7c
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 56 ++++++++++++++---------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 6a0587ac8ae4..fbd34bad7c34 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -5,9 +5,10 @@ expat, tre, makeWrapper
 }:
 
 let
-  buildExtension = extension: extraBuildInputs:
+  buildExtension = stdenv.lib.makeOverridable ({ name, gawkextlib, extraBuildInputs ? [] }:
+    let is_extension = !isNull gawkextlib; in
     stdenv.mkDerivation rec {
-      pname = "gawkextlib-${extension}";
+      pname = "gawkextlib-${name}";
       version = "unstable-2019-11-21";
 
       src = fetchgit {
@@ -20,20 +21,23 @@ let
         [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
 
       buildInputs = [ gawk ] ++ extraBuildInputs;
-      propagatedBuildInputs = [ gawkextlib ];
+      propagatedBuildInputs = stdenv.lib.optional is_extension gawkextlib;
 
-      configureFlags = [
+      configureFlags = stdenv.lib.optionals is_extension [
         "--with-gawkextlib=${gawkextlib}/lib/"
         "LDFLAGS=-L${gawkextlib}/lib"
       ];
 
       postPatch = ''
-        cd ${extension}
+        cd ${name}
       '';
       installPhase = ''
         runHook preInstall
         mkdir -p $out/lib
         cp ./.libs/* $out/lib
+      '' + (stdenv.lib.optionalString (!is_extension) ''
+        cp ../lib/gawkextlib.h $out/lib/.
+      '') + ''
         runHook postInstall
       '';
 
@@ -58,31 +62,25 @@ let
         platforms = platforms.unix;
         maintainers = with maintainers; [ tomberek ];
       };
-    };
-  gawkextlib = (buildExtension "lib" []).overrideAttrs (old: {
-    configureFlags = [];
-    propagatedBuildInputs = [];
-    postInstall = ''
-      cp ../lib/gawkextlib.h $out/lib/.
-    '';
-  });
+    });
+  gawkextlib = buildExtension { gawkextlib = null; name = "lib"; };
   libs = {
-    abort       = buildExtension "abort"       [              ];
-    aregex      = buildExtension "aregex"      [ tre          ];
-    csv         = buildExtension "csv"         [              ];
-    errno       = buildExtension "errno"       [              ];
-    gd          = buildExtension "gd"          [ gd           ];
-    haru        = buildExtension "haru"        [ libharu      ];
-    json        = buildExtension "json"        [ rapidjson    ];
-    lmdb        = buildExtension "lmdb"        [ lmdb         ];
-    mbs         = buildExtension "mbs"         [ glibcLocales ];
-    mpfr        = buildExtension "mpfr"        [ gmp mpfr     ];
-    nl_langinfo = buildExtension "nl_langinfo" [              ];
-    pgsql       = buildExtension "pgsql"       [ postgresql   ];
-    redis       = buildExtension "redis"       [ hiredis      ];
-    xml         = buildExtension "xml"         [ expat libiconv ];
-    timex       = buildExtension "timex"       [              ];
-    select      = buildExtension "select"      [              ];
+    abort       = buildExtension { inherit gawkextlib; name = "abort"; };
+    aregex      = buildExtension { inherit gawkextlib; name = "aregex";      extraBuildInputs = [ tre          ]; };
+    csv         = buildExtension { inherit gawkextlib; name = "csv";  };
+    errno       = buildExtension { inherit gawkextlib; name = "errno"; };
+    gd          = buildExtension { inherit gawkextlib; name = "gd";          extraBuildInputs = [ gd           ]; };
+    haru        = buildExtension { inherit gawkextlib; name = "haru";        extraBuildInputs = [ libharu      ]; };
+    json        = buildExtension { inherit gawkextlib; name = "json";        extraBuildInputs = [ rapidjson    ]; };
+    lmdb        = buildExtension { inherit gawkextlib; name = "lmdb";        extraBuildInputs = [ lmdb         ]; };
+    mbs         = buildExtension { inherit gawkextlib; name = "mbs";         extraBuildInputs = [ glibcLocales ]; };
+    mpfr        = buildExtension { inherit gawkextlib; name = "mpfr";        extraBuildInputs = [ gmp mpfr     ]; };
+    nl_langinfo = buildExtension { inherit gawkextlib; name = "nl_langinfo"; };
+    pgsql       = buildExtension { inherit gawkextlib; name = "pgsql";       extraBuildInputs = [ postgresql   ]; };
+    redis       = buildExtension { inherit gawkextlib; name = "redis";       extraBuildInputs = [ hiredis      ]; };
+    xml         = buildExtension { inherit gawkextlib; name = "xml";         extraBuildInputs = [ expat libiconv ]; };
+    timex       = buildExtension { inherit gawkextlib; name = "timex"; };
+    select      = buildExtension { inherit gawkextlib; name = "select"; };
   };
 in recurseIntoAttrs (libs // {
   inherit gawkextlib;
