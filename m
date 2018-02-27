From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luatex: add prefix to patch so it applies with default patch flags
Date: Tue, 27 Feb 2018 17:18:50 +0000
Message-ID: <35887.patch.af73962f4506@nixpkgs.nixlore.dev>
In-Reply-To: <35887@nixpkgs.nixlore.dev>
References: <35887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35887/commits/af73962f4506ca8070d986f40cca0ab8c301a518
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/luatex-gcc7.patch | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/luatex-gcc7.patch b/pkgs/tools/typesetting/tex/texlive/luatex-gcc7.patch
index 4535d98de3b0..cdaa968bd421 100644
--- a/pkgs/tools/typesetting/tex/texlive/luatex-gcc7.patch
+++ b/pkgs/tools/typesetting/tex/texlive/luatex-gcc7.patch
@@ -4,8 +4,8 @@ https://www.tug.org/pipermail/tex-live/2017-June/040192.html
  texk/web2c/luatexdir/luaffi/ffi.h   |    2 +-
  2 files changed, 5 insertions(+), 1 deletion(-)
 
---- texk/web2c/luatexdir/luaffi/ctype.c
-+++ texk/web2c/luatexdir/luaffi/ctype.c	2017-05-31 13:08:25.421741873 +0000
+--- a/texk/web2c/luatexdir/luaffi/ctype.c
++++ b/texk/web2c/luatexdir/luaffi/ctype.c       2017-05-31 13:08:25.421741873 +0000
 @@ -245,6 +245,10 @@ void* to_cdata(lua_State* L, int idx, st
  
      lua_pop(L, 1); /* mt */
@@ -17,8 +17,8 @@ https://www.tug.org/pipermail/tex-live/2017-June/040192.html
      *ct = cd->type;
      lua_getuservalue(L, idx);
  
---- texk/web2c/luatexdir/luaffi/ffi.h
-+++ texk/web2c/luatexdir/luaffi/ffi.h	2017-06-01 09:12:45.128442092 +0000
+--- a/texk/web2c/luatexdir/luaffi/ffi.h
++++ b/texk/web2c/luatexdir/luaffi/ffi.h 2017-06-01 09:12:45.128442092 +0000
 @@ -370,7 +370,7 @@ __declspec(align(16))
  #endif
  struct cdata {
