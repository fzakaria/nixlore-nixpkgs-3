From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] s/buildGawkextlibExtension/buildExtension/
Date: Sat, 08 Dec 2018 09:27:43 +0000
Message-ID: <51721.patch.924f7b6097c2@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/924f7b6097c223336a6dcdbf47556bcfa24ba1d4
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 36 ++++++++++++++---------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index b93778f7e770..6a0587ac8ae4 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -5,7 +5,7 @@ expat, tre, makeWrapper
 }:
 
 let
-  buildGawkextlibExtension = extension: extraBuildInputs:
+  buildExtension = extension: extraBuildInputs:
     stdenv.mkDerivation rec {
       pname = "gawkextlib-${extension}";
       version = "unstable-2019-11-21";
@@ -59,7 +59,7 @@ let
         maintainers = with maintainers; [ tomberek ];
       };
     };
-  gawkextlib = (buildGawkextlibExtension "lib" []).overrideAttrs (old: {
+  gawkextlib = (buildExtension "lib" []).overrideAttrs (old: {
     configureFlags = [];
     propagatedBuildInputs = [];
     postInstall = ''
@@ -67,22 +67,22 @@ let
     '';
   });
   libs = {
-    abort       = buildGawkextlibExtension "abort"       [              ];
-    aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
-    csv         = buildGawkextlibExtension "csv"         [              ];
-    errno       = buildGawkextlibExtension "errno"       [              ];
-    gd          = buildGawkextlibExtension "gd"          [ gd           ];
-    haru        = buildGawkextlibExtension "haru"        [ libharu      ];
-    json        = buildGawkextlibExtension "json"        [ rapidjson    ];
-    lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
-    mbs         = buildGawkextlibExtension "mbs"         [ glibcLocales ];
-    mpfr        = buildGawkextlibExtension "mpfr"        [ gmp mpfr     ];
-    nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
-    pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
-    redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
-    xml         = buildGawkextlibExtension "xml"         [ expat libiconv ];
-    timex       = buildGawkextlibExtension "timex"       [              ];
-    select      = buildGawkextlibExtension "select"      [              ];
+    abort       = buildExtension "abort"       [              ];
+    aregex      = buildExtension "aregex"      [ tre          ];
+    csv         = buildExtension "csv"         [              ];
+    errno       = buildExtension "errno"       [              ];
+    gd          = buildExtension "gd"          [ gd           ];
+    haru        = buildExtension "haru"        [ libharu      ];
+    json        = buildExtension "json"        [ rapidjson    ];
+    lmdb        = buildExtension "lmdb"        [ lmdb         ];
+    mbs         = buildExtension "mbs"         [ glibcLocales ];
+    mpfr        = buildExtension "mpfr"        [ gmp mpfr     ];
+    nl_langinfo = buildExtension "nl_langinfo" [              ];
+    pgsql       = buildExtension "pgsql"       [ postgresql   ];
+    redis       = buildExtension "redis"       [ hiredis      ];
+    xml         = buildExtension "xml"         [ expat libiconv ];
+    timex       = buildExtension "timex"       [              ];
+    select      = buildExtension "select"      [              ];
   };
 in recurseIntoAttrs (libs // {
   inherit gawkextlib;
