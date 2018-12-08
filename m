From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] enable tests on darwin
Date: Sat, 08 Dec 2018 09:27:45 +0000
Message-ID: <51721.patch.c05fd1bb71b5@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/c05fd1bb71b52b6dced538a9fef456c839f2653f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index fbd34bad7c34..15cc4be184db 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -5,7 +5,7 @@ expat, tre, makeWrapper
 }:
 
 let
-  buildExtension = stdenv.lib.makeOverridable ({ name, gawkextlib, extraBuildInputs ? [] }:
+  buildExtension = stdenv.lib.makeOverridable ({ name, gawkextlib, extraBuildInputs ? [], doCheck ? true }:
     let is_extension = !isNull gawkextlib; in
     stdenv.mkDerivation rec {
       pname = "gawkextlib-${name}";
@@ -44,7 +44,7 @@ let
       setupHook = ./setup-hook.sh;
       inherit gawk;
 
-      doCheck = stdenv.isLinux;
+      inherit doCheck;
       checkInputs = [ more ];
 
       meta = with stdenv.lib; {
@@ -72,8 +72,17 @@ let
     gd          = buildExtension { inherit gawkextlib; name = "gd";          extraBuildInputs = [ gd           ]; };
     haru        = buildExtension { inherit gawkextlib; name = "haru";        extraBuildInputs = [ libharu      ]; };
     json        = buildExtension { inherit gawkextlib; name = "json";        extraBuildInputs = [ rapidjson    ]; };
-    lmdb        = buildExtension { inherit gawkextlib; name = "lmdb";        extraBuildInputs = [ lmdb         ]; };
-    mbs         = buildExtension { inherit gawkextlib; name = "mbs";         extraBuildInputs = [ glibcLocales ]; };
+    lmdb        = buildExtension { inherit gawkextlib; name = "lmdb";        extraBuildInputs = [ lmdb         ];
+      #  mdb_env_open(env, /dev/null)
+      #! No such device
+      #  mdb_env_open(env, /dev/null)
+      #! Operation not supported by device
+      doCheck = !stdenv.isDarwin;
+    };
+    mbs         = buildExtension { inherit gawkextlib; name = "mbs";         extraBuildInputs = [ glibcLocales ];
+      #! "spät": length: 5, mbs_length: 6, wcswidth: 4
+      doCheck = !stdenv.isDarwin;
+    };
     mpfr        = buildExtension { inherit gawkextlib; name = "mpfr";        extraBuildInputs = [ gmp mpfr     ]; };
     nl_langinfo = buildExtension { inherit gawkextlib; name = "nl_langinfo"; };
     pgsql       = buildExtension { inherit gawkextlib; name = "pgsql";       extraBuildInputs = [ postgresql   ]; };
