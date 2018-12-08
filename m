From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] move more to checkInputs
Date: Sat, 08 Dec 2018 09:27:42 +0000
Message-ID: <51721.patch.73e1416e9cd1@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/73e1416e9cd1534abb5e5b147b3e6627e224a181
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 761652aa94bc..b93778f7e770 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -41,6 +41,7 @@ let
       inherit gawk;
 
       doCheck = stdenv.isLinux;
+      checkInputs = [ more ];
 
       meta = with stdenv.lib; {
         homepage = "https://sourceforge.net/projects/gawkextlib/";
@@ -70,7 +71,7 @@ let
     aregex      = buildGawkextlibExtension "aregex"      [ tre          ];
     csv         = buildGawkextlibExtension "csv"         [              ];
     errno       = buildGawkextlibExtension "errno"       [              ];
-    gd          = buildGawkextlibExtension "gd"          [ gd more      ];
+    gd          = buildGawkextlibExtension "gd"          [ gd           ];
     haru        = buildGawkextlibExtension "haru"        [ libharu      ];
     json        = buildGawkextlibExtension "json"        [ rapidjson    ];
     lmdb        = buildGawkextlibExtension "lmdb"        [ lmdb         ];
@@ -81,7 +82,7 @@ let
     redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
     xml         = buildGawkextlibExtension "xml"         [ expat libiconv ];
     timex       = buildGawkextlibExtension "timex"       [              ];
-    select      = buildGawkextlibExtension "select"      [ more         ];
+    select      = buildGawkextlibExtension "select"      [              ];
   };
 in recurseIntoAttrs (libs // {
   inherit gawkextlib;
