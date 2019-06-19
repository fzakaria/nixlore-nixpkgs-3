From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks: 3.0.4 -> 3.1.3
Date: Wed, 19 Jun 2019 13:51:31 +0000
Message-ID: <63523.patch.014cead773e9@nixpkgs.nixlore.dev>
In-Reply-To: <63523@nixpkgs.nixlore.dev>
References: <63523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63523/commits/014cead773e9a394b03c40290fd8537a73bbf73e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update darwin.patch for new version of the file.
---
 .../tools/misc/luarocks/darwin-3.0.x.patch        | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/misc/luarocks/darwin-3.0.x.patch b/pkgs/development/tools/misc/luarocks/darwin-3.0.x.patch
index a5e4ac461b48..d67867584fe5 100644
--- a/pkgs/development/tools/misc/luarocks/darwin-3.0.x.patch
+++ b/pkgs/development/tools/misc/luarocks/darwin-3.0.x.patch
@@ -1,20 +1,17 @@
-diff --git a/src/luarocks/core/cfg.lua b/src/luarocks/core/cfg.lua
-index f93e67a..2eb2db9 100644
---- a/src/luarocks/core/cfg.lua
-+++ b/src/luarocks/core/cfg.lua
-@@ -425,9 +425,9 @@ local function make_defaults(lua_version, target_cpu, platforms, home)
+diff --git i/src/luarocks/core/cfg.lua w/src/luarocks/core/cfg.lua
+index c5af5a2..1949fdc 100644
+--- i/src/luarocks/core/cfg.lua
++++ w/src/luarocks/core/cfg.lua
+@@ -425,7 +425,7 @@ local function make_defaults(lua_version, target_cpu, platforms, home)
        defaults.external_lib_extension = "dylib"
        defaults.arch = "macosx-"..target_cpu
        defaults.variables.LIBFLAG = "-bundle -undefined dynamic_lookup -all_load"
--      defaults.variables.STAT = "/usr/bin/stat"
-+      defaults.variables.STAT = "stat"
-       defaults.variables.STATFLAG = "-f '%A'"
 -      local version = util.popen_read("sw_vers -productVersion")
 +      local version = "10.10"
        version = tonumber(version and version:match("^[^.]+%.([^.]+)")) or 3
        if version >= 10 then
           version = 8
-@@ -436,8 +436,8 @@ local function make_defaults(lua_version, target_cpu, platforms, home)
+@@ -434,8 +434,8 @@ local function make_defaults(lua_version, target_cpu, platforms, home)
        else
           defaults.gcc_rpath = false
        end
