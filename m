From: "Tom Bereknyei" <tom@dds.mil>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] gawkextlib: init at unstable
Date: Sat, 08 Dec 2018 09:27:32 +0000
Message-ID: <51721.patch.24a23ceb6aa0@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/24a23ceb6aa0991cc58a381214d2c236b139a659
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update with suggestions from veprbl

Update

Refactor gawk extensions

Use setupHook mechanism to produce AWKLIBPATH, though still uses a
wrapper in the end. Independently builds extensions. Provide example
gawk-with-extensions to show use.
---
 pkgs/tools/text/gawk/gawk-with-extensions.nix |  12 +++
 pkgs/tools/text/gawk/gawkextlib.nix           | 101 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   6 ++
 3 files changed, 119 insertions(+)
 create mode 100644 pkgs/tools/text/gawk/gawk-with-extensions.nix
 create mode 100644 pkgs/tools/text/gawk/gawkextlib.nix

diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
new file mode 100644
index 000000000000..fd00e01413ee
--- /dev/null
+++ b/pkgs/tools/text/gawk/gawk-with-extensions.nix
@@ -0,0 +1,12 @@
+{ runCommand, gawk, extensions ? [ ], makeWrapper }:
+
+runCommand "gawk-with-extensions" {
+  buildInputs = [ makeWrapper gawk ] ++ extensions;
+} ''
+  mkdir -p $out/bin
+  for i in ${gawk}/bin/*; do
+    name="$(basename "$i")"
+    makeWrapper $i $out/bin/$name \
+      --suffix AWKLIBPATH : "${gawk}/lib/gawk:''${AWKLIBPATH:-}"
+  done
+''
diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
new file mode 100644
index 000000000000..66ecfafd6220
--- /dev/null
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -0,0 +1,101 @@
+{ stdenv, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
+, libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib, libharu, lmdb, gmp
+, glibcLocales, mpfr, more, postgresql, hiredis, expat, tre, makeWrapper
+}:
+
+let
+  buildGawkextlibExtension = extension: extraDeps:
+    stdenv.mkDerivation rec {
+      name = "gawkextlib-${extension}-2019-11-21";
+
+      src = fetchgit {
+        url = "git://git.code.sf.net/p/gawkextlib/code";
+        rev = "f70f10da2804e4fd0a0bac57736e9c1cf21e345d";
+        sha256 = "sha256-M3bBjOp8OrrOosEDScEgJUEFJPYApaC/do3QYRP6DmU=";
+      };
+
+      nativeBuildInputs =
+        [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
+
+      buildInputs = [
+        gawk
+        gawkextlib
+        #rapidjson gd shapelib libharu
+        #lmdb gmp mpfr postgresql hiredis expat tre
+      ] ++ extraDeps;
+      configureFlags = [
+        "--with-gawkextlib=${gawkextlib}/lib/"
+        "LDFLAGS=-L${gawkextlib}/lib"
+      ];
+
+      postPatch = ''
+        cd ${extension}
+      '';
+      installPhase = ''
+        mkdir -p $out/lib
+        cp ./.libs/* $out/lib
+        runHook postInstall
+      '';
+
+      # Needed for some tests
+      preCheck = ''
+        AWKLIBPATH=${gawk}/lib/gawk
+      '';
+      setupHook = writeText "setupHook.sh" ''
+        export AWKLIBPATH="''${AWKLIBPATH-}''${AWKLIBPATH:+:}"@out@/lib
+      '';
+
+      doCheck = stdenv.isLinux;
+
+      meta = with stdenv.lib; {
+        homepage = "https://sourceforge.net/projects/gawkextlib/";
+        description = "Dynamically loaded extension libraries for GNU AWK";
+        longDescription = ''
+          The gawkextlib project provides several extension libraries for
+          gawk (GNU AWK), as well as libgawkextlib containing some APIs that
+          are useful for building gawk extension libraries. These libraries
+          enable gawk to process XML data, interact with a PostgreSQL
+          database, use the GD graphics library, and perform unlimited
+          precision MPFR calculations.
+        '';
+        license = licenses.gpl3Plus;
+        platforms = platforms.unix;
+        maintainers = with maintainers; [ tomberek ];
+      };
+    };
+  gawkextlib = (buildGawkextlibExtension "lib" []).overrideAttrs (old: {
+    configureFlags = null;
+    buildInputs = [ gawk ];
+    postInstall = ''
+      cp ../lib/gawkextlib.h $out/lib/.
+    '';
+  });
+in {
+
+  # callPackage injects extra items into the root attrSet
+  full = {
+    inherit gawkextlib;
+
+    abort       = buildGawkextlibExtension "abort"       [              ];
+    aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
+    csv         = buildGawkextlibExtension "csv"         [              ];
+    errno       = buildGawkextlibExtension "errno"       [              ];
+    gd          = buildGawkextlibExtension "gd"          [ gd more      ];
+    haru        = buildGawkextlibExtension "haru"        [ libharu      ];
+    json        = buildGawkextlibExtension "json"        [ rapidjson    ];
+    lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
+    mbs         = buildGawkextlibExtension "mbs"         [ glibcLocales ];
+    mpfr        = buildGawkextlibExtension "mpfr"        [ gmp mpfr     ];
+    nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
+    pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
+    select      = buildGawkextlibExtension "select"      [ more         ];
+    xml         = buildGawkextlibExtension "xml"         [ expat        ];
+    timex       = buildGawkextlibExtension "timex"       [              ];
+
+    redis = (buildGawkextlibExtension "redis" [ hiredis ]).overrideAttrs
+      (old: {
+        configureFlags = old.configureFlags
+          ++ [ "--with-hiredis=${hiredis}/lib/" ];
+      });
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5353048d830a..5a43c33855b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3393,6 +3393,12 @@ in
     inherit (darwin) locale;
   };
 
+  gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
+    inherit gawk;
+    extensions = builtins.attrValues gawkextlib-extensions.full;
+  };
+  gawkextlib-extensions = callPackage ../tools/text/gawk/gawkextlib.nix {};
+
   gawkInteractive = appendToName "interactive"
     (gawk.override { interactive = true; });
 
