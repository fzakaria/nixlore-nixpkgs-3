From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] run nixfmt
Date: Sat, 08 Dec 2018 09:27:46 +0000
Message-ID: <51721.patch.cf72ae9696da@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/cf72ae9696da5f9e4c5fa5c4f5f8e504e7ed5188
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 210 ++++++++++++++++++----------
 1 file changed, 138 insertions(+), 72 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 15cc4be184db..4e7da1404ab3 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -1,95 +1,161 @@
-{ stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook,
-autoconf, automake, libiconv, libtool, texinfo, gettext, gawk, rapidjson, gd,
-shapelib, libharu, lmdb, gmp, glibcLocales, mpfr, more, postgresql, hiredis,
-expat, tre, makeWrapper
-}:
+{ stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook
+, autoconf, automake, libiconv, libtool, texinfo, gettext, gawk, rapidjson, gd
+, shapelib, libharu, lmdb, gmp, glibcLocales, mpfr, more, postgresql, hiredis
+, expat, tre, makeWrapper }:
 
 let
-  buildExtension = stdenv.lib.makeOverridable ({ name, gawkextlib, extraBuildInputs ? [], doCheck ? true }:
-    let is_extension = !isNull gawkextlib; in
-    stdenv.mkDerivation rec {
-      pname = "gawkextlib-${name}";
-      version = "unstable-2019-11-21";
+  buildExtension = stdenv.lib.makeOverridable
+    ({ name, gawkextlib, extraBuildInputs ? [ ], doCheck ? true }:
+      let is_extension = !isNull gawkextlib;
+      in stdenv.mkDerivation rec {
+        pname = "gawkextlib-${name}";
+        version = "unstable-2019-11-21";
 
-      src = fetchgit {
-        url = "git://git.code.sf.net/p/gawkextlib/code";
-        rev = "f70f10da2804e4fd0a0bac57736e9c1cf21e345d";
-        sha256 = "0r8fz89n3l4dfszs1980yqj0ah95430lj0y1lb7blfkwxa6c2xik";
-      };
+        src = fetchgit {
+          url = "git://git.code.sf.net/p/gawkextlib/code";
+          rev = "f70f10da2804e4fd0a0bac57736e9c1cf21e345d";
+          sha256 = "0r8fz89n3l4dfszs1980yqj0ah95430lj0y1lb7blfkwxa6c2xik";
+        };
 
-      nativeBuildInputs =
-        [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
+        nativeBuildInputs = [
+          autoconf
+          automake
+          libtool
+          autoreconfHook
+          pkgconfig
+          texinfo
+          gettext
+        ];
 
-      buildInputs = [ gawk ] ++ extraBuildInputs;
-      propagatedBuildInputs = stdenv.lib.optional is_extension gawkextlib;
+        buildInputs = [ gawk ] ++ extraBuildInputs;
+        propagatedBuildInputs = stdenv.lib.optional is_extension gawkextlib;
 
-      configureFlags = stdenv.lib.optionals is_extension [
-        "--with-gawkextlib=${gawkextlib}/lib/"
-        "LDFLAGS=-L${gawkextlib}/lib"
-      ];
+        configureFlags = stdenv.lib.optionals is_extension [
+          "--with-gawkextlib=${gawkextlib}/lib/"
+          "LDFLAGS=-L${gawkextlib}/lib"
+        ];
 
-      postPatch = ''
-        cd ${name}
-      '';
-      installPhase = ''
-        runHook preInstall
-        mkdir -p $out/lib
-        cp ./.libs/* $out/lib
-      '' + (stdenv.lib.optionalString (!is_extension) ''
-        cp ../lib/gawkextlib.h $out/lib/.
-      '') + ''
-        runHook postInstall
-      '';
+        postPatch = ''
+          cd ${name}
+        '';
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out/lib
+          cp ./.libs/* $out/lib
+        '' + (stdenv.lib.optionalString (!is_extension) ''
+          cp ../lib/gawkextlib.h $out/lib/.
+        '') + ''
+          runHook postInstall
+        '';
 
-      setupHook = ./setup-hook.sh;
-      inherit gawk;
+        setupHook = ./setup-hook.sh;
+        inherit gawk;
 
-      inherit doCheck;
-      checkInputs = [ more ];
+        inherit doCheck;
+        checkInputs = [ more ];
 
-      meta = with stdenv.lib; {
-        homepage = "https://sourceforge.net/projects/gawkextlib/";
-        description = "Dynamically loaded extension libraries for GNU AWK";
-        longDescription = ''
-          The gawkextlib project provides several extension libraries for
-          gawk (GNU AWK), as well as libgawkextlib containing some APIs that
-          are useful for building gawk extension libraries. These libraries
-          enable gawk to process XML data, interact with a PostgreSQL
-          database, use the GD graphics library, and perform unlimited
-          precision MPFR calculations.
-        '';
-        license = licenses.gpl3Plus;
-        platforms = platforms.unix;
-        maintainers = with maintainers; [ tomberek ];
-      };
-    });
-  gawkextlib = buildExtension { gawkextlib = null; name = "lib"; };
+        meta = with stdenv.lib; {
+          homepage = "https://sourceforge.net/projects/gawkextlib/";
+          description = "Dynamically loaded extension libraries for GNU AWK";
+          longDescription = ''
+            The gawkextlib project provides several extension libraries for
+            gawk (GNU AWK), as well as libgawkextlib containing some APIs that
+            are useful for building gawk extension libraries. These libraries
+            enable gawk to process XML data, interact with a PostgreSQL
+            database, use the GD graphics library, and perform unlimited
+            precision MPFR calculations.
+          '';
+          license = licenses.gpl3Plus;
+          platforms = platforms.unix;
+          maintainers = with maintainers; [ tomberek ];
+        };
+      });
+  gawkextlib = buildExtension {
+    gawkextlib = null;
+    name = "lib";
+  };
   libs = {
-    abort       = buildExtension { inherit gawkextlib; name = "abort"; };
-    aregex      = buildExtension { inherit gawkextlib; name = "aregex";      extraBuildInputs = [ tre          ]; };
-    csv         = buildExtension { inherit gawkextlib; name = "csv";  };
-    errno       = buildExtension { inherit gawkextlib; name = "errno"; };
-    gd          = buildExtension { inherit gawkextlib; name = "gd";          extraBuildInputs = [ gd           ]; };
-    haru        = buildExtension { inherit gawkextlib; name = "haru";        extraBuildInputs = [ libharu      ]; };
-    json        = buildExtension { inherit gawkextlib; name = "json";        extraBuildInputs = [ rapidjson    ]; };
-    lmdb        = buildExtension { inherit gawkextlib; name = "lmdb";        extraBuildInputs = [ lmdb         ];
+    abort = buildExtension {
+      inherit gawkextlib;
+      name = "abort";
+    };
+    aregex = buildExtension {
+      inherit gawkextlib;
+      name = "aregex";
+      extraBuildInputs = [ tre ];
+    };
+    csv = buildExtension {
+      inherit gawkextlib;
+      name = "csv";
+    };
+    errno = buildExtension {
+      inherit gawkextlib;
+      name = "errno";
+    };
+    gd = buildExtension {
+      inherit gawkextlib;
+      name = "gd";
+      extraBuildInputs = [ gd ];
+    };
+    haru = buildExtension {
+      inherit gawkextlib;
+      name = "haru";
+      extraBuildInputs = [ libharu ];
+    };
+    json = buildExtension {
+      inherit gawkextlib;
+      name = "json";
+      extraBuildInputs = [ rapidjson ];
+    };
+    lmdb = buildExtension {
+      inherit gawkextlib;
+      name = "lmdb";
+      extraBuildInputs = [ lmdb ];
       #  mdb_env_open(env, /dev/null)
       #! No such device
       #  mdb_env_open(env, /dev/null)
       #! Operation not supported by device
       doCheck = !stdenv.isDarwin;
     };
-    mbs         = buildExtension { inherit gawkextlib; name = "mbs";         extraBuildInputs = [ glibcLocales ];
+    mbs = buildExtension {
+      inherit gawkextlib;
+      name = "mbs";
+      extraBuildInputs = [ glibcLocales ];
       #! "spät": length: 5, mbs_length: 6, wcswidth: 4
       doCheck = !stdenv.isDarwin;
     };
-    mpfr        = buildExtension { inherit gawkextlib; name = "mpfr";        extraBuildInputs = [ gmp mpfr     ]; };
-    nl_langinfo = buildExtension { inherit gawkextlib; name = "nl_langinfo"; };
-    pgsql       = buildExtension { inherit gawkextlib; name = "pgsql";       extraBuildInputs = [ postgresql   ]; };
-    redis       = buildExtension { inherit gawkextlib; name = "redis";       extraBuildInputs = [ hiredis      ]; };
-    xml         = buildExtension { inherit gawkextlib; name = "xml";         extraBuildInputs = [ expat libiconv ]; };
-    timex       = buildExtension { inherit gawkextlib; name = "timex"; };
-    select      = buildExtension { inherit gawkextlib; name = "select"; };
+    mpfr = buildExtension {
+      inherit gawkextlib;
+      name = "mpfr";
+      extraBuildInputs = [ gmp mpfr ];
+    };
+    nl_langinfo = buildExtension {
+      inherit gawkextlib;
+      name = "nl_langinfo";
+    };
+    pgsql = buildExtension {
+      inherit gawkextlib;
+      name = "pgsql";
+      extraBuildInputs = [ postgresql ];
+    };
+    redis = buildExtension {
+      inherit gawkextlib;
+      name = "redis";
+      extraBuildInputs = [ hiredis ];
+    };
+    xml = buildExtension {
+      inherit gawkextlib;
+      name = "xml";
+      extraBuildInputs = [ expat libiconv ];
+    };
+    timex = buildExtension {
+      inherit gawkextlib;
+      name = "timex";
+    };
+    select = buildExtension {
+      inherit gawkextlib;
+      name = "select";
+    };
   };
 in recurseIntoAttrs (libs // {
   inherit gawkextlib;
