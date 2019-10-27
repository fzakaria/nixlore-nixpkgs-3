From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_1: Properly name CVE patch
Date: Sun, 27 Oct 2019 10:56:35 +0000
Message-ID: <72076.patch.bc4c3b58bd14@nixpkgs.nixlore.dev>
In-Reply-To: <72076@nixpkgs.nixlore.dev>
References: <72076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72076/commits/bc4c3b58bd1401798085421b3801929c77a9c52b
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the CVE identifier is in the patch name, vulnix knows, that this
package is not affected by the CVE anymore.
---
 .../lua-5/5.1-CVE-2014-5461.patch             | 21 +++++++++++++++++++
 ...x-stack-overflow-in-vararg-functions.patch | 21 -------------------
 .../interpreters/lua-5/default.nix            |  2 +-
 3 files changed, 22 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/interpreters/lua-5/5.1-CVE-2014-5461.patch
 delete mode 100644 pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch

diff --git a/pkgs/development/interpreters/lua-5/5.1-CVE-2014-5461.patch b/pkgs/development/interpreters/lua-5/5.1-CVE-2014-5461.patch
new file mode 100644
index 000000000000..31d3b8bdee76
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/5.1-CVE-2014-5461.patch
@@ -0,0 +1,21 @@
+From: Enrico Tassi <gareuselesinge@debian.org>
+Date: Tue, 26 Aug 2014 16:20:55 +0200
+Subject: Fix stack overflow in vararg functions
+
+---
+ src/ldo.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/ldo.c b/src/ldo.c
+index d1bf786..30333bf 100644
+--- a/src/ldo.c
++++ b/src/ldo.c
+@@ -274,7 +274,7 @@ int luaD_precall (lua_State *L, StkId func, int nresults) {
+     CallInfo *ci;
+     StkId st, base;
+     Proto *p = cl->p;
+-    luaD_checkstack(L, p->maxstacksize);
++    luaD_checkstack(L, p->maxstacksize + p->numparams);
+     func = restorestack(L, funcr);
+     if (!p->is_vararg) {  /* no varargs? */
+       base = func + 1;
diff --git a/pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch b/pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch
deleted file mode 100644
index 31d3b8bdee76..000000000000
--- a/pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-From: Enrico Tassi <gareuselesinge@debian.org>
-Date: Tue, 26 Aug 2014 16:20:55 +0200
-Subject: Fix stack overflow in vararg functions
-
----
- src/ldo.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/ldo.c b/src/ldo.c
-index d1bf786..30333bf 100644
---- a/src/ldo.c
-+++ b/src/ldo.c
-@@ -274,7 +274,7 @@ int luaD_precall (lua_State *L, StkId func, int nresults) {
-     CallInfo *ci;
-     StkId st, base;
-     Proto *p = cl->p;
--    luaD_checkstack(L, p->maxstacksize);
-+    luaD_checkstack(L, p->maxstacksize + p->numparams);
-     func = restorestack(L, funcr);
-     if (!p->is_vararg) {  /* no varargs? */
-       base = func + 1;
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 08645dfb77f3..16bd02c0bf6a 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -49,7 +49,7 @@ in rec {
     sourceVersion = { major = "5"; minor = "1"; patch = "5"; };
     hash = "2640fc56a795f29d28ef15e13c34a47e223960b0240e8cb0a82d9b0738695333";
     patches = (if stdenv.isDarwin then [ ./5.1.darwin.patch ] else [ dsoPatch51 ])
-      ++ [ ./5.1.0004-Fix-stack-overflow-in-vararg-functions.patch ];
+      ++ [ ./5.1-CVE-2014-5461.patch ];
   };
 
   luajit_2_0 = import ../luajit/2.0.nix {
