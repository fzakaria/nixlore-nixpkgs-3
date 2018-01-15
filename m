From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] NOW WORKS WITH ROCKSPEC
Date: Mon, 15 Jan 2018 15:53:09 +0000
Message-ID: <33903.patch.93f2f69f93f9@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/93f2f69f93f9760d7406e8ffe6c72fc20b64bf93
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/build-lua-package.nix  | 23 +++++++++++++----
 .../lua-modules/generated-packages.nix        | 25 +++++++++++++++----
 pkgs/development/lua-modules/overrides.nix    |  2 +-
 3 files changed, 39 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index 0d9a730c3f48..cf079daddb04 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -59,7 +59,8 @@ name ? "${attrs.pname}-${attrs.version}"
 # relative to srcRoot, path to the rockspec to use when using j
 , rockspecFilename ?  "../*.rockspec"
 
-, rockspecBased ? srcs != null
+, knownRockspec ? null
+# , rockspecBased ? srcs != null
 
 , ... } @ attrs:
 
@@ -91,8 +92,10 @@ let
   '';
 
   #
-  rockspecs = lib.filter (a: lib.hasSuffix ".rockspec" ) srcs;
-  rockspecFilename = if rockspecs == [] then null else builtins.head rockspecs;
+  # rockspecs = lib.filter (a: lib.hasSuffix ".rockspec" ) srcs;
+  # == []
+  # fetchedRockspec = if rockspecBased then builtins.head srcs else null;
+    # builtins.head rockspecs;
 
 in
 toLuaModule ( lua.stdenv.mkDerivation (
@@ -112,11 +115,14 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
   # that works only for src.rock
   setSourceRoot= let
     name_only=(builtins.parseDrvName name).name;
-    in ''
+  in
+    # TODO define it differently depending if src.rock or rockspec based
+    lib.optionalString (knownRockspec == null)
+  ''
     # format is rockspec_basename/source_basename
     # rockspec can set it via spec.source.dir
     folder=$(find . -mindepth 2 -maxdepth 2 -type d -path '*${name_only}*/*'|head -n1)
-    sourceRoot=$folder
+    sourceRoot="$folder"
   '';
 
   configurePhase = ''
@@ -126,7 +132,13 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
     ${luarocks_content}
     EOF
     export LUAROCKS_CONFIG=$PWD/${luarocks_config};
+  ''
+  + lib.optionalString (knownRockspec != null) ''
 
+    # prevent the following error
+    # Inconsistency between rockspec filename (42fm1b3d7iv6fcbhgm9674as3jh6y2sh-luv-1.22.0-1.rockspec) and its contents (luv-1.22.0-1.rockspec)
+    rockspecFilename="$TMP/$(stripHash ''${knownRockspec})"
+    cp ''${knownRockspec} $rockspecFilename
     runHook postConfigure
   '';
 
@@ -166,6 +178,7 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
     # we force the use of the upper level since it is
     # the sole rockspec in that folder
     # maybe we could reestablish dependency checking via passing --rock-trees
+
     echo "ROCKSPEC $rockspecFilename"
     nix_warn "cwd: $PWD"
     $LUAROCKS make --deps-mode=none --tree $out ''${rockspecFilename}
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 27fb35987aef..08da6435af84 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -834,16 +834,31 @@ luv = buildLuarocksPackage {
   pname = "luv";
   version = "1.22.0-1";
 
-  srcs = [
-      (fetchurl {
+  # setSourceRoot = "cd
+  sourceRoot = "luv-1.22.0-1";
+  setSourceRoot = "";
+
+  knownRockspec = (fetchurl {
     url    = https://luarocks.org/luv-1.22.0-1.rockspec;
     sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
-  })
+  }).outPath;
+
+  # srcs = [
+  #     (fetchurl {
+  #   url    = https://luarocks.org/luv-1.22.0-1.rockspec;
+  #   sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
+  # })
+  # (fetchurl {
+  #   url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
+  #   sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
+  # })
+  # ];
+  src =
   (fetchurl {
     url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
     sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
-  })
-  ];
+  });
+
   disabled = ( luaOlder "5.1");
 
   propagatedBuildInputs = [lua pkgs.libuv ];
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index bdce34545dbe..7d200a33ef37 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -97,7 +97,7 @@ with self; with pkgs;
   luv = super.luv.overrideAttrs(oa: {
     propagatedBuildInputs = oa.propagatedBuildInputs ++ [pkgs.libuv ];
     # deps/lua-compat-5.3/rockspecs/compat53-0.5-1.rockspec
-    rockspecFilename = "deps/lua-compat-5.3/rockspecs/compat53-scm-0.rockspec";
+    # rockspecFilename = "deps/lua-compat-5.3/rockspecs/compat53-scm-0.rockspec";
   });
 
   busted = super.busted.overrideAttrs(oa: {
