From: "Richard Ipsum" <richardipsum@fastmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-scrypt: init at 1.2
Date: Sun, 29 Oct 2017 14:36:51 +0000
Message-ID: <30930.patch.ae26e871a567@nixpkgs.nixlore.dev>
In-Reply-To: <30930@nixpkgs.nixlore.dev>
References: <30930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30930/commits/ae26e871a567144061f499417e8838b37d7803ee
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index c94a401db0fb..8576a95e0a5c 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -8,7 +8,7 @@
 { fetchurl, fetchzip, stdenv, lua, callPackage, unzip, zziplib, pkgconfig, libtool
 , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat, cairo
 , perl, gtk2, python, glib, gobjectIntrospection, libevent, zlib, autoreconfHook
-, fetchFromGitHub, libmpack, which
+, fetchFromGitHub, libmpack, which, libscrypt,
 }:
 
 let
@@ -277,6 +277,37 @@ let
     };
   };
 
+  lua-scrypt = buildLuaPackage rec {
+    name = "lua-scrypt-${version}";
+    version = "1.2";
+    src = fetchurl {
+      url = "https://git.gitano.org.uk/lua-scrypt.git/snapshot/lua-scrypt-1.2.tar.bz2";
+      sha256 = "0n62ynlhan2m1axl6ilfrv5rp63dbqsidmpbakndl4niblsny2s2";
+    };
+
+    nativeBuildInputs = [ which pkgconfig ];
+    propagatedBuildInputs = [ libscrypt ];
+
+    preBuild = ''
+      makeFlagsArray=(
+        CFLAGS+=-DTRUST_LIBSCRYPT_SALT_GEN
+        INST_LIBDIR="$out/lib/lua/${lua.luaversion}"
+        INST_LUADIR="$out/share/lua/${lua.luaversion}"
+        LUA_BINDIR="$out/bin"
+        LUA_INCDIR="-I${lua}/include"
+        LUA_LIBDIR="-L${lua}/lib"
+      );
+    '';
+
+    meta = with stdenv.lib; {
+      description = "Lua binding to libscrypt";
+      homepage = "https://www.gitano.org.uk/lua-scrypt/";
+      license = licenses.mit;
+      maintainers = with maintainers; [ richardipsum ];
+      platforms = platforms.unix;
+    };
+  };
+
   luasec = buildLuaPackage rec {
     name = "sec-0.6";
 
