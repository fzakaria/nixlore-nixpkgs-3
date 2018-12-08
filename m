From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] implement gawkextlib.full
Date: Sat, 08 Dec 2018 09:27:41 +0000
Message-ID: <51721.patch.a91b974e6b89@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/a91b974e6b8932307f6d198d93fe249591cb2d06
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawk-with-extensions.nix |  6 +--
 pkgs/tools/text/gawk/gawkextlib.nix           | 42 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
index 9562d1cfce1a..027ae0790aa8 100644
--- a/pkgs/tools/text/gawk/gawk-with-extensions.nix
+++ b/pkgs/tools/text/gawk/gawk-with-extensions.nix
@@ -1,11 +1,7 @@
 { runCommand, gawk, lib, extensions, makeWrapper }:
 
-let filtered_ext = with lib;
-   filterAttrs (n: v: n != "override" && n != "overrideDerivation" ) extensions;
-
-in
 runCommand "gawk-with-extensions" {
-  buildInputs = [ makeWrapper gawk ] ++ (builtins.attrValues filtered_ext);
+  buildInputs = [ makeWrapper gawk ] ++ extensions;
 } ''
   mkdir -p $out/bin
   for i in ${gawk}/bin/*; do
diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index bffb1e5594cb..761652aa94bc 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -65,25 +65,25 @@ let
       cp ../lib/gawkextlib.h $out/lib/.
     '';
   });
-in recurseIntoAttrs {
-
-# callPackage injects extra items into the root attrSet
+  libs = {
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
+    redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
+    xml         = buildGawkextlibExtension "xml"         [ expat libiconv ];
+    timex       = buildGawkextlibExtension "timex"       [              ];
+    select      = buildGawkextlibExtension "select"      [ more         ];
+  };
+in recurseIntoAttrs (libs // {
   inherit gawkextlib;
-
-  abort       = buildGawkextlibExtension "abort"       [              ];
-  aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
-  csv         = buildGawkextlibExtension "csv"         [              ];
-  errno       = buildGawkextlibExtension "errno"       [              ];
-  gd          = buildGawkextlibExtension "gd"          [ gd more      ];
-  haru        = buildGawkextlibExtension "haru"        [ libharu      ];
-  json        = buildGawkextlibExtension "json"        [ rapidjson    ];
-  lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
-  mbs         = buildGawkextlibExtension "mbs"         [ glibcLocales ];
-  mpfr        = buildGawkextlibExtension "mpfr"        [ gmp mpfr     ];
-  nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
-  pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
-  redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
-  xml         = buildGawkextlibExtension "xml"         [ expat libiconv ];
-  timex       = buildGawkextlibExtension "timex"       [              ];
-  select      = buildGawkextlibExtension "select"      [ more         ];
-}
+  full = builtins.attrValues libs;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0063e11acaa..9a6d9f3be46e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3394,7 +3394,7 @@ in
   };
 
   gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
-    extensions = gawkextlib;
+    extensions = gawkextlib.full;
   };
   gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix {};
 
