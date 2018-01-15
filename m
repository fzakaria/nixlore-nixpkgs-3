From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] WIP
Date: Mon, 15 Jan 2018 15:53:13 +0000
Message-ID: <33903.patch.da2725ae3ae0@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/da2725ae3ae0dadf3c2cc0858420e43e7cff7312
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.3.nix    |  3 ---
 .../interpreters/lua-5/build-lua-package.nix   | 18 ++++--------------
 2 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index 8a249e298578..82a213bad882 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -1,9 +1,6 @@
 { stdenv, fetchurl, readline, compat ? false
-, hostPlatform
-, makeWrapper
 , lua-setup-hook, callPackage
 , self
-, getLuaPath, getLuaCPath
 , luaPackages, packageOverrides ? (self: super: {})
 }:
 
diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index cf079daddb04..b42165f06916 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -3,9 +3,7 @@
 , lua
 , stdenv
 , wrapLua
-, unzip
 , writeText
-# Whether the derivation provides a lua module or not.
 , toLuaModule
 }:
 
@@ -52,15 +50,16 @@ name ? "${attrs.pname}-${attrs.version}"
 
 # appended to luarocks generated config
 # in peculiar variables like { EVENT_INCDIR } can be useful to work around
-# luarocks limitations, ie, luarocks consider include/lib folders to be subfolders of the same package in external_deps_dirs
+# luarocks limitations, ie, luarocks consider include/lib folders to be
+# subfolders of the same package in external_deps_dirs
 # as explained in https://github.com/luarocks/luarocks/issues/766
 , extraConfig ? ""
 
 # relative to srcRoot, path to the rockspec to use when using j
 , rockspecFilename ?  "../*.rockspec"
 
+# set when derivation is generated from a rockspec
 , knownRockspec ? null
-# , rockspecBased ? srcs != null
 
 , ... } @ attrs:
 
@@ -91,12 +90,6 @@ let
     ${extraConfig}
   '';
 
-  #
-  # rockspecs = lib.filter (a: lib.hasSuffix ".rockspec" ) srcs;
-  # == []
-  # fetchedRockspec = if rockspecBased then builtins.head srcs else null;
-    # builtins.head rockspecs;
-
 in
 toLuaModule ( lua.stdenv.mkDerivation (
 builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
@@ -116,7 +109,7 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
   setSourceRoot= let
     name_only=(builtins.parseDrvName name).name;
   in
-    # TODO define it differently depending if src.rock or rockspec based
+    # defined differently depending if generated from rock or rockspec
     lib.optionalString (knownRockspec == null)
   ''
     # format is rockspec_basename/source_basename
@@ -163,7 +156,6 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
 
   shellHook = attrs.shellHook or ''
     ${preShellHook}
-    echo "shellHook triggered"
     ${postShellHook}
   '';
 
@@ -179,8 +171,6 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
     # the sole rockspec in that folder
     # maybe we could reestablish dependency checking via passing --rock-trees
 
-    echo "ROCKSPEC $rockspecFilename"
-    nix_warn "cwd: $PWD"
     $LUAROCKS make --deps-mode=none --tree $out ''${rockspecFilename}
 
     # to prevent collisions when creating environments
