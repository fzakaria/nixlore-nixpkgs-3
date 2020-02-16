From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome window manager can't load GTK+3 introspection
Date: Sun, 16 Feb 2020 05:49:25 +0000
Message-ID: <75410.c586672178@nixpkgs.nixlore.dev>
In-Reply-To: <75410@nixpkgs.nixlore.dev>
References: <75410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75410#issuecomment-586672178
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the original issue (`Can't load GTK+3 introspection`):
```
$ git grep -5 "Can't load GTK+3 intr"                                             master:5
lib/beautiful/gtk.lua-    local _gtk_status, Gtk = pcall(function()
lib/beautiful/gtk.lua-        return require('lgi').Gtk
lib/beautiful/gtk.lua-    end)
lib/beautiful/gtk.lua-    if not _gtk_status or not Gtk then
lib/beautiful/gtk.lua-        gears_debug.print_warning(
lib/beautiful/gtk.lua:            "Can't load GTK+3 introspection. "..
lib/beautiful/gtk.lua-            "Seems like GTK+3 is not installed or `lua-lgi` was built with an incompatible GTK+3 version."
lib/beautiful/gtk.lua-        )
lib/beautiful/gtk.lua-        return nil
lib/beautiful/gtk.lua-    end
```
So, this is the `gtk`-theme, which tries to fetch colors from Gtk. On Debian, this depends on the package `gir1.2-gtk-3.0`. On NixOS... well, you already support it!
https://github.com/NixOS/nixpkgs/blob/6d881472ef7c6a592eda36c2783130dc03c678b9/pkgs/applications/window-managers/awesome/default.nix#L9-L13

> from a quick glance it doesn't look like the flag uses the --search paths?

Yup, `--version` does not use `--search`... :-/

Quick hack that would add, but is way too much copy&paste:
```diff
diff --git a/awesome.c b/awesome.c
index 413b64c90..cbb2d2a36 100644
--- a/awesome.c
+++ b/awesome.c
@@ -622,7 +622,7 @@ main(int argc, char **argv)
         switch(opt)
         {
           case 'v':
-            eprint_version();
+            eprint_version(&searchpath);
             break;
           case 'h':
             exit_help(EXIT_SUCCESS);
diff --git a/common/version.c b/common/version.c
index 00833a952..8eba2ec00 100644
--- a/common/version.c
+++ b/common/version.c
@@ -30,14 +30,81 @@
 #include <lauxlib.h>
 #include <xcb/randr.h> /* for XCB_RANDR_GET_MONITORS */
 
+/* Add things to the string on top of the stack */
+static void
+add_to_search_path(lua_State *L, string_array_t *searchpath, bool for_lua)
+{
+    if (LUA_TSTRING != lua_type(L, -1))
+    {
+        warn("package.path is not a string");
+        return;
+    }
+
+    foreach(entry, *searchpath)
+    {
+        int components;
+        size_t len = a_strlen(*entry);
+        lua_pushliteral(L, ";");
+        lua_pushlstring(L, *entry, len);
+        if (for_lua)
+            lua_pushliteral(L, "/?.lua");
+        else
+            lua_pushliteral(L, "/?.so");
+        lua_concat(L, 3);
+
+        if (for_lua)
+        {
+            lua_pushliteral(L, ";");
+            lua_pushlstring(L, *entry, len);
+            lua_pushliteral(L, "/?/init.lua");
+            lua_concat(L, 3);
+
+            components = 2;
+        } else {
+            components = 1;
+        }
+        lua_concat(L, components + 1); /* concatenate with string on top of the stack */
+    }
+
+    /* add Lua lib path (/usr/share/awesome/lib by default) */
+    if (for_lua)
+    {
+        lua_pushliteral(L, ";" AWESOME_LUA_LIB_PATH "/?.lua");
+        lua_pushliteral(L, ";" AWESOME_LUA_LIB_PATH "/?/init.lua");
+        lua_concat(L, 3); /* concatenate with thing on top of the stack when we were called */
+    } else {
+        lua_pushliteral(L, ";" AWESOME_LUA_LIB_PATH "/?.so");
+        lua_concat(L, 2); /* concatenate with thing on top of the stack when we were called */
+    }
+}
+
 /** \brief Print version message and quit program.
  * \param executable program name
  */
 void
-eprint_version(void)
+eprint_version(string_array_t *searchpath)
 {
     lua_State *L = luaL_newstate();
     luaL_openlibs(L);
+
+    /* add Lua search paths */
+    lua_getglobal(L, "package");
+    if (LUA_TTABLE != lua_type(L, 1))
+    {
+        warn("package is not a table");
+        abort();
+    }
+
+    lua_getfield(L, 1, "path");
+    add_to_search_path(L, searchpath, true);
+    lua_setfield(L, 1, "path"); /* package.path = "concatenated string" */
+
+    lua_getfield(L, 1, "cpath");
+    add_to_search_path(L, searchpath, false);
+    lua_setfield(L, 1, "cpath"); /* package.cpath = "concatenated string" */
+
+    lua_pop(L, 1); /* pop "package" */
+
     lua_getglobal(L, "_VERSION");
     lua_getglobal(L, "jit");
 
diff --git a/common/version.h b/common/version.h
index 7bf3bc908..2591a44c8 100644
--- a/common/version.h
+++ b/common/version.h
@@ -22,7 +22,9 @@
 #ifndef AWESOME_COMMON_VERSION_H
 #define AWESOME_COMMON_VERSION_H
 
-void eprint_version(void) __attribute__ ((noreturn));
+#include "luaa.h" /* yup, this should not be here */
+
+void eprint_version(string_array_t *) __attribute__ ((noreturn));
 const char *awesome_version_string(void);
 const char *awesome_release_string(void);
 
```
Feel free to open an issue over at the AwesomeWM repository for this. Alternatively, just patch out the LGI version info from `--version` in NixOS and replace it by e.g. `[not possible on NixOS]`. That would be simpler (for me). ;-)
