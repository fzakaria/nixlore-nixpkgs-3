From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] Cleanup nested structure. Limit overrides only to when needed
Date: Sat, 08 Dec 2018 09:27:35 +0000
Message-ID: <51721.patch.2a985818b1af@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/2a985818b1affde06d09712cfcfe77b37e9a017e
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawk-with-extensions.nix |  8 ++-
 pkgs/tools/text/gawk/gawkextlib.nix           | 55 +++++++++----------
 pkgs/top-level/all-packages.nix               |  6 +-
 3 files changed, 33 insertions(+), 36 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
index 86e6128aa96d..9562d1cfce1a 100644
--- a/pkgs/tools/text/gawk/gawk-with-extensions.nix
+++ b/pkgs/tools/text/gawk/gawk-with-extensions.nix
@@ -1,7 +1,11 @@
-{ runCommand, gawk, extensions ? [], makeWrapper }:
+{ runCommand, gawk, lib, extensions, makeWrapper }:
 
+let filtered_ext = with lib;
+   filterAttrs (n: v: n != "override" && n != "overrideDerivation" ) extensions;
+
+in
 runCommand "gawk-with-extensions" {
-  buildInputs = [ makeWrapper gawk ] ++ extensions;
+  buildInputs = [ makeWrapper gawk ] ++ (builtins.attrValues filtered_ext);
 } ''
   mkdir -p $out/bin
   for i in ${gawk}/bin/*; do
diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index bad399479b1e..b4876f5df439 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -1,4 +1,4 @@
-{ stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
+{ stdenv, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
 , libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib, libharu, lmdb, gmp
 , glibcLocales, mpfr, more, postgresql, hiredis, expat, tre, makeWrapper
 }:
@@ -35,10 +35,6 @@ let
         runHook postInstall
       '';
 
-      # Needed for some tests
-      preCheck = ''
-        AWKLIBPATH=${gawk}/lib/gawk
-      '';
       setupHook = ./setup-hook.sh;
 
       doCheck = stdenv.isLinux;
@@ -66,32 +62,31 @@ let
       cp ../lib/gawkextlib.h $out/lib/.
     '';
   });
-in recurseIntoAttrs {
+in {
 
-  # callPackage injects extra items into the root attrSet
-  extensions = {
-    inherit gawkextlib;
+# callPackage injects extra items into the root attrSet
+  inherit gawkextlib;
 
-    abort       = buildGawkextlibExtension "abort"       [              ];
-    aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
-    csv         = buildGawkextlibExtension "csv"         [              ];
-    errno       = buildGawkextlibExtension "errno"       [              ];
-    gd          = buildGawkextlibExtension "gd"          [ gd more      ];
-    haru        = buildGawkextlibExtension "haru"        [ libharu      ];
-    json        = buildGawkextlibExtension "json"        [ rapidjson    ];
-    lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
-    mbs         = buildGawkextlibExtension "mbs"         [ glibcLocales ];
-    mpfr        = buildGawkextlibExtension "mpfr"        [ gmp mpfr     ];
-    nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
-    pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
-    select      = buildGawkextlibExtension "select"      [ more         ];
-    xml         = buildGawkextlibExtension "xml"         [ expat        ];
-    timex       = buildGawkextlibExtension "timex"       [              ];
+  abort       = buildGawkextlibExtension "abort"       [              ];
+  aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
+  csv         = buildGawkextlibExtension "csv"         [              ];
+  errno       = buildGawkextlibExtension "errno"       [              ];
+  gd          = buildGawkextlibExtension "gd"          [ gd more      ];
+  haru        = buildGawkextlibExtension "haru"        [ libharu      ];
+  json        = buildGawkextlibExtension "json"        [ rapidjson    ];
+  lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
+  mbs         = buildGawkextlibExtension "mbs"         [ glibcLocales ];
+  mpfr        = buildGawkextlibExtension "mpfr"        [ gmp mpfr     ];
+  nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
+  pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
+  redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
+  xml         = buildGawkextlibExtension "xml"         [ expat        ];
+  timex       = buildGawkextlibExtension "timex"       [              ];
 
-    redis = (buildGawkextlibExtension "redis" [ hiredis ]).overrideAttrs
-      (old: {
-        configureFlags = old.configureFlags
-          ++ [ "--with-hiredis=${hiredis}/lib/" ];
-      });
-  };
+  select = (buildGawkextlibExtension "select" [ more ]).overrideAttrs (old: {
+    # Needed for tests
+    preCheck = ''
+      AWKLIBPATH=${gawk}/lib/gawk
+    '';
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d714d263b6d..e0063e11acaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3394,11 +3394,9 @@ in
   };
 
   gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
-    extensions = let
-      gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix {};
-      in
-        builtins.attrValues gawkextlib.extensions;
+    extensions = gawkextlib;
   };
+  gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix {};
 
   gawkInteractive = appendToName "interactive"
     (gawk.override { interactive = true; });
