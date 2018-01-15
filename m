From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] lua: added lua.withPackages
Date: Mon, 15 Jan 2018 15:53:04 +0000
Message-ID: <33903.patch.1f026636ff6f@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/1f026636ff6f63190c91c38187337a3e3af70c95
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/index.xml            |   2 +-
 doc/languages-frameworks/lua.section.md       | 259 ++++++
 doc/languages-frameworks/lua.xml              |  48 --
 maintainers/scripts/lua_packages.sh           |  44 +
 .../scripts/update-luarocks-packages.sh       | 113 +++
 .../services/x11/window-managers/awesome.nix  |  14 +-
 pkgs/applications/editors/neovim/default.nix  |  50 +-
 pkgs/applications/editors/neovim/wrapper.nix  |   1 -
 pkgs/applications/editors/vis/default.nix     |  10 +-
 .../networking/browsers/luakit/default.nix    |   2 +-
 .../machine-learning/torch/torch-distro.nix   |  18 +-
 pkgs/applications/video/mpv/default.nix       |   4 +-
 pkgs/applications/video/quvi/tool.nix         |   2 +-
 .../window-managers/awesome/default.nix       |  21 +-
 pkgs/development/compilers/terra/default.nix  |   4 +
 pkgs/development/interpreters/lua-5/5.1.nix   |  28 +-
 .../interpreters/lua-5/5.2.darwin.patch       |   4 +-
 pkgs/development/interpreters/lua-5/5.2.nix   |  38 +-
 pkgs/development/interpreters/lua-5/5.3.nix   |  39 +-
 .../interpreters/lua-5/build-lua-package.nix  | 179 ++++
 .../interpreters/lua-5/build-rocks.nix        |   0
 .../interpreters/lua-5/build-rockspec.nix     |   0
 .../interpreters/lua-5/filesystem.nix         |   2 +-
 .../interpreters/lua-5/setup-hook.nix         |  15 +
 .../interpreters/lua-5/setup-hook.sh          |  72 ++
 .../interpreters/lua-5/sockets.nix            |   6 +-
 .../interpreters/lua-5/with-packages.nix      |   4 +
 .../interpreters/lua-5/wrap-lua.nix           |  19 +
 pkgs/development/interpreters/lua-5/wrap.sh   | 104 +++
 .../interpreters/lua-5/wrapper.nix            |  72 ++
 pkgs/development/interpreters/lua-5/zip.nix   |   2 +-
 .../interpreters/luajit/default.nix           | 123 +--
 pkgs/development/libraries/torch/default.nix  |   4 +
 .../lua-modules/generic/default.nix           |   6 +-
 .../tools/misc/luarocks/default.nix           |  39 +-
 .../tools/misc/luarocks/setup-hook.sh         |  14 +
 pkgs/games/crawl/default.nix                  |   4 +-
 pkgs/games/mudlet/default.nix                 |  19 +-
 pkgs/os-specific/linux/conky/default.nix      |   2 +-
 pkgs/servers/dns/knot-resolver/default.nix    |   9 +-
 pkgs/servers/xmpp/prosody/default.nix         |  29 +-
 pkgs/tools/typesetting/sile/default.nix       |  25 +-
 pkgs/top-level/all-packages.nix               |  86 +-
 pkgs/top-level/lua-generated-packages.nix     | 812 ++++++++++++++++++
 pkgs/top-level/lua-packages.nix               |  85 +-
 45 files changed, 2162 insertions(+), 271 deletions(-)
 create mode 100644 doc/languages-frameworks/lua.section.md
 delete mode 100644 doc/languages-frameworks/lua.xml
 create mode 100644 maintainers/scripts/lua_packages.sh
 create mode 100755 maintainers/scripts/update-luarocks-packages.sh
 create mode 100644 pkgs/development/interpreters/lua-5/build-lua-package.nix
 create mode 100644 pkgs/development/interpreters/lua-5/build-rocks.nix
 create mode 100644 pkgs/development/interpreters/lua-5/build-rockspec.nix
 create mode 100644 pkgs/development/interpreters/lua-5/setup-hook.nix
 create mode 100644 pkgs/development/interpreters/lua-5/setup-hook.sh
 create mode 100644 pkgs/development/interpreters/lua-5/with-packages.nix
 create mode 100644 pkgs/development/interpreters/lua-5/wrap-lua.nix
 create mode 100644 pkgs/development/interpreters/lua-5/wrap.sh
 create mode 100644 pkgs/development/interpreters/lua-5/wrapper.nix
 create mode 100644 pkgs/development/tools/misc/luarocks/setup-hook.sh
 create mode 100644 pkgs/top-level/lua-generated-packages.nix

diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
index 4564df98fe99..a1b5e081f628 100644
--- a/doc/languages-frameworks/index.xml
+++ b/doc/languages-frameworks/index.xml
@@ -19,7 +19,7 @@
  <xi:include href="idris.section.xml" />
  <xi:include href="ios.section.xml" />
  <xi:include href="java.xml" />
- <xi:include href="lua.xml" />
+ <xi:include href="lua.section.xml" />
  <xi:include href="node.section.xml" />
  <xi:include href="ocaml.xml" />
  <xi:include href="perl.xml" />
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
new file mode 100644
index 000000000000..acd75dc37825
--- /dev/null
+++ b/doc/languages-frameworks/lua.section.md
@@ -0,0 +1,259 @@
+---
+title: Lua
+author: Matthieu Coudron
+date: 2018-03-01
+---
+
+# User's Guide to Lua Infrastructure
+
+## Using Lua
+
+### Overview of Lua
+
+Several versions of the Lua interpreter are available: luajit, lua5.1, 5.2, 5.3.
+The architecture is very similar to python's so you can mostly replace `python`
+with lua in the previous documentation.
+The attribute `lua` refers to the default interpreter, which is currently Lua5.1. It is also possible to refer to specific versions, e.g. `lua_52` refers to Lua 5.2.
+
+Lua libraries are in separate sets, with one set per interpreter version.
+
+The interpreters have several common attributes. One of these attributes is
+`pkgs`, which is a package set of Lua libraries for this specific
+interpreter. E.g., the `busted` package corresponding to the default interpreter
+is `python.pkgs.busted`, and the lua 5.2 version is lua_52.pkgs.busted`.
+The main package set contains aliases to these package sets, e.g.
+`luaPackages` refers to `lua_51.pkgs` and `lua_52Packages` to
+`lua_52.pkgs`.
+
+### Installing Lua and packages
+
+#### Lua environment defined in separate `.nix` file
+
+Create a file, e.g. `build.nix`, with the following expression
+```nix
+with import <nixpkgs> {};
+
+lua_52.withPackages (ps: with ps; [ busted luafilesystem ])
+```
+and install it in your profile with
+```shell
+nix-env -if build.nix
+```
+Now you can use the Lua interpreter, as well as the extra packages (`busted`,
+`luafilesystem`) that you added to the environment.
+
+#### Lua environment defined in `~/.config/nixpkgs/config.nix`
+
+If you prefer to, you could also add the environment as a package override to the Nixpkgs set, e.g.
+using `config.nix`,
+```nix
+{ # ...
+
+  packageOverrides = pkgs: with pkgs; {
+    myLuaEnv = lua_52.withPackages (ps: with ps; [ busted luafilesystem ]);
+  };
+}
+```
+and install it in your profile with
+```shell
+nix-env -iA nixpkgs.myLuaEnv
+```
+The environment is is installed by referring to the attribute, and considering
+the `nixpkgs` channel was used.
+
+#### Lua environment defined in `/etc/nixos/configuration.nix`
+
+For the sake of completeness, here's another example how to install the environment system-wide.
+
+```nix
+{ # ...
+
+  environment.systemPackages = with pkgs; [
+    (lua.withPackages(ps: with ps; [ busted luafilesystem ]))
+  ];
+}
+```
+
+### Temporary Lua environment with `nix-shell`
+
+For development you may need to use multiple environments.
+`nix-shell` gives the possibility to temporarily load another environment, akin
+to `virtualenv`.
+
+There are two methods for loading a shell with Lua packages. The first and recommended method
+is to create an environment with `lua.buildEnv` or `lua.withPackages` and load that. E.g.
+```sh
+$ nix-shell -p 'lua.withPackages(ps: with ps; [ busted luafilesystem ])'
+```
+opens a shell from which you can launch the interpreter
+```sh
+[nix-shell:~] lua
+```
+The other method, which is not recommended, does not create an environment and requires you to list the packages directly,
+
+```sh
+$ nix-shell -p lua.pkgs.busted lua.pkgs.luafilesystem
+```
+Again, it is possible to launch the interpreter from the shell.
+The Lua interpreter has the attribute `pkgs` which contains all Lua libraries for that specific interpreter.
+
+
+## Developing with Lua
+
+Now that you know how to get a working Lua environment with Nix, it is time
+to go forward and start actually developing with Lua. There are two ways to
+package lua software, either it is on luarocks and most of it can be taken care
+of by the luarocks2nix converter or the packaging has to be done manually.
+Let's present the luarocks way first and the manual one in a second time.
+
+### Packaging a library on luarocks
+
+Luarocks.org is the main repository of lua packages. The site proposes two types of packages, the rockspec and the src.rock (equivalent of a rockspec but with the source). These packages can have different build types such as `cmake`, `builtin` etc (See https://github.com/luarocks/luarocks/wiki/Rockspec-format).
+
+A list of luarocks generated packages is visible at pkgs/top-level/lua-generated-packages.nix.
+
+
+Luarocks2nix is a tool capable of generating nix derivations from a rockspec file but there are at the moment some limits
+1. The nix derivation will try to fetch the sources from the src.rock file.
+   This can be worked around by using `luarocks pack <PKG>.rockspec` and then
+   upload the file on luarocks.org.
+2. nix won't work with all packages. If the package lists `external_dependencies` in its rockspec file then it won't work.
+
+You can run `nix-shell -p luarocks-nix` and then `luarocks convert2nix
+PKG_NAME`. Once you have checked the package works without modifications, you can add it to `maintainers/scripts/update-luarocks-packages.sh`
+Nix rely on luarocks to install lua packages, basically it runs:
+`luarocks make --deps-mode=none --tree $out`
+
+#### Packaging a library manually
+
+You can develop your package as you usually would, just don't forget to wrap it
+within a `toLuaModule` call.
+
+
+
+## Lua Reference
+
+### Lua interpreters
+
+Versions 5.1, 5.2 and 5.3 of the lua interpreter are available as
+respectively `lua_51`, `lua_52` and `lua_53`.
+The default interpreter, `lua`, maps to `lua_51`. The luajit interpreter is also available.
+The Nix expressions for the interpreters can be found in
+`pkgs/development/interpreters/lua`.
+
+All packages depending on any Lua interpreter get appended
+`out/share/{lua.version}/?.lua` to `$LUA_PATH` if such directory
+exists.
+
+#### Attributes on lua interpreters packages
+
+Each interpreter has the following attributes:
+
+- `interpreter`. Alias for `${lua}/bin/lua`.
+- `buildEnv`. Function to build python interpreter environments with extra packages bundled together. See section *python.buildEnv function* for usage and documentation.
+- `withPackages`. Simpler interface to `buildEnv`.
+- `pkgs`. Set of Lua packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
+
+
+#### `buildLuaPackage` function
+
+The `buildLuaPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
+The following is an example:
+```nix
+luaexpat = buildLuaPackage rec {
+  pname = "luaexpat";
+  version = "1.3.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
+    sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
+  };
+  disabled = luaOlder "5.1";
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = http://www.keplerproject.org/luaexpat/;
+    description="XML Expat parsing";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+```
+
+The `buildLuaPackage` delegates most tasks to luarocks:
+
+* it adds `luarocks` as an unpacker for `src.rock` files (in fact zip files)
+* configurePhase` writes a temporary luarocks configuration file which location
+is exported via the environment variable `LUAROCKS_CONFIG`.
+* In the `buildPhase`, nothing is done.
+* `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and
+install the package
+* In the `postFixup` phase, the `wrapLuaPrograms` bash function is called to
+  wrap all programs in the `$out/bin/*` directory to include `$PATH`
+  environment variable and add dependent libraries to script's `LUA_PATH` and
+  `LUA_CPATH`.
+
+As in Perl, dependencies on other Lua packages can be specified in the
+`buildInputs` and `propagatedBuildInputs` attributes.  If something is
+exclusively a build-time dependency, use `buildInputs`; if it’s  a runtime
+dependency, use `propagatedBuildInputs`.
+
+By default `meta.platforms` is set to the same value
+as the interpreter unless overridden otherwise.
+
+#### `buildLuaApplication` function
+
+The `buildLuaApplication` function is practically the same as `buildLuaPackage`.
+The difference is that `buildLuaPackage` by default prefixes the names of the packages with the version of the interpreter.
+Because with an application we're not interested in multiple version the prefix is dropped.
+
+#### lua.withPackages function
+
+The `lua.withPackages` function provides a simpler interface to the `python.buildEnv` functionality.
+It takes a function as an argument that is passed the set of python packages and returns the list
+of the packages to be included in the environment. Using the `withPackages` function, the previous
+example for the luafilesystem environment can be written like this:
+```nix
+with import <nixpkgs> {};
+
+lua.withPackages (ps: [ps.luafilesystem])
+```
+
+`withPackages` passes the correct package set for the specific interpreter version as an argument to the function. In the above example, `ps` equals `luaPackages`.
+But you can also easily switch to using lua_52:
+```nix
+with import <nixpkgs> {};
+
+lua_52.withPackages (ps: [ps.lua])
+```
+
+Now, `ps` is set to `lua_52Packages`, matching the version of the interpreter.
+
+### Lua/nixpkgs ecosystem
+
+Lua packages can be generated with the tool after being added to the whitelist in
+maintainers/scripts/update-luarocks-packages.sh
+
+Packages inside nixpkgs are written by hand.
+
+- [luarocks2nix](https://github.com/teto/luarocks)
+
+
+### Possible Todos
+
+* support rockspecs
+* export/use version specific variables such as LUA_PATH_5_2/LUAROCKS_CONFIG_5_2
+* let luarocks check for dependencies via exporting the different rocktrees in temporary config
+* add luarocks supported_platforms support to luarocks2nix]]
+
+### Lua Contributing guidelines
+
+Following rules should be respected:
+
+* Make sure libraries build for all Lua interpreters.
+* Commit names of Lua libraries should reflect that they are Lua libraries, so write for example `lua.luafilesystem: 1.11 -> 1.12`.
+
diff --git a/doc/languages-frameworks/lua.xml b/doc/languages-frameworks/lua.xml
deleted file mode 100644
index 210140299960..000000000000
--- a/doc/languages-frameworks/lua.xml
+++ /dev/null
@@ -1,48 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-lua">
- <title>Lua</title>
-
- <para>
-  Lua packages are built by the <varname>buildLuaPackage</varname> function.
-  This function is implemented in
-  <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generic/default.nix">
-  <filename>pkgs/development/lua-modules/generic/default.nix</filename></link>
-  and works similarly to <varname>buildPerlPackage</varname>. (See
-  <xref linkend="sec-language-perl"/> for details.)
- </para>
-
- <para>
-  Lua packages are defined in
-  <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/lua-packages.nix"><filename>pkgs/top-level/lua-packages.nix</filename></link>.
-  Most of them are simple. For example:
-<programlisting>
-fileSystem = buildLuaPackage {
-  name = "filesystem-1.6.2";
-  src = fetchurl {
-    url = "https://github.com/keplerproject/luafilesystem/archive/v1_6_2.tar.gz";
-    sha256 = "1n8qdwa20ypbrny99vhkmx8q04zd2jjycdb5196xdhgvqzk10abz";
-  };
-  meta = {
-    homepage = "https://github.com/keplerproject/luafilesystem";
-    hydraPlatforms = stdenv.lib.platforms.linux;
-    maintainers = with maintainers; [ flosse ];
-  };
-};
-  </programlisting>
- </para>
-
- <para>
-  Though, more complicated package should be placed in a seperate file in
-  <link
-  xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules"><filename>pkgs/development/lua-modules</filename></link>.
- </para>
-
- <para>
-  Lua packages accept additional parameter <varname>disabled</varname>, which
-  defines the condition of disabling package from luaPackages. For example, if
-  package has <varname>disabled</varname> assigned to <literal>lua.luaversion
-  != "5.1"</literal>, it will not be included in any luaPackages except
-  lua51Packages, making it only be built for lua 5.1.
- </para>
-</section>
diff --git a/maintainers/scripts/lua_packages.sh b/maintainers/scripts/lua_packages.sh
new file mode 100644
index 000000000000..9cc726f13507
--- /dev/null
+++ b/maintainers/scripts/lua_packages.sh
@@ -0,0 +1,44 @@
+declare -A pkg_list=(
+[ansicolors]=""
+[dkjson]=""
+[lpty]=""
+[lrexlib-gnu]=""
+[lrexlib-posix]=""
+[ltermbox]=""
+[lua-cjson]=""
+[lua-cmsgpack]=""
+[lua_cliargs]=""
+[lua-iconv]=""
+[lua-term]=""
+[lua-zlib]=""
+[luacheck]=""
+[luadbi]=""
+[luaexpat]=""
+[luaffi]="http://luarocks.org/dev"
+[luaevent]=""
+[luasocket]=""
+[luasec]=""
+[luafilesystem]=""
+[luaposix]=""
+[luasec]=""
+[luazip]=""
+[luuid]=""
+[penlight]=""
+[say]=""
+[std.normalize]=""
+[std._debug]=""
+[luv]=""
+[luasystem]=""
+
+# once we can work with rockspec, we can get rid of these
+[mediator_lua]="http://luarocks.org/manifests/teto"
+[mpack]="http://luarocks.org/manifests/teto"
+[nvim-client]="http://luarocks.org/manifests/teto"
+[busted]="http://luarocks.org/manifests/teto" #rc-3won'twork
+[luassert]="http://luarocks.org/manifests/teto"
+
+# there is an error in the rockspec buildtype "bultin"
+[coxpcall]="https://luarocks.org/manifests/hisham"
+[lpeg]="https://luarocks.org/manifests/gvvaughan"
+)
+
diff --git a/maintainers/scripts/update-luarocks-packages.sh b/maintainers/scripts/update-luarocks-packages.sh
new file mode 100755
index 000000000000..20626297a2cd
--- /dev/null
+++ b/maintainers/scripts/update-luarocks-packages.sh
@@ -0,0 +1,113 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p lua5_2.withPackages(ps:[ps.luarocks-nix]) nix-prefetch-scripts
+
+# You'll likely want to use
+# ``
+# nixpkgs $ maintainers/scripts/update-luarocks-packages.sh > pkgs/top-level/lua-generated-packages.nix
+# ``
+# to update all libraries in that folder.
+
+
+# stop the script upon C-C
+set -eu -o pipefail
+
+if [ $# -lt 1 ]; then
+    echo "Usage: $0 GENERATED_FILENAME"
+    echo "(most likely pkgs/top-level/lua-generated-packages.nix)"
+    exit 1
+fi
+
+GENERATED_NIXFILE="$1"
+PACKAGE=""
+# we have to use a temp file else
+TMP_FILE="$(mktemp)"
+
+exit_trap()
+{
+  local lc="$BASH_COMMAND" rc=$?
+  test $rc -eq 0 || echo "*** error $rc: $lc"
+}
+
+trap exit_trap EXIT
+
+
+# -p <PKG> package
+while getopts "p:" opt; do
+  case $opt in
+    p)
+      echo "Generating nix derivation for $OPTARG !" >&2
+      PACKAGE="$OPTARG"
+      ;;
+    \?)
+      echo "Invalid option: -$OPTARG" >&2
+      ;;
+  esac
+done
+
+# read returns a non-zero return code when it reaches EOF
+# so disable the checks just for the 2 read
+set +e
+read -d '' -r HEADER <<EOM
+/* ${GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
+Regenerate it with:
+nixpkgs$ ${0} ${GENERATED_NIXFILE}
+*/
+{
+self
+, lua
+, buildLuaPackage
+, stdenv
+, fetchurl
+, luaAtLeast
+, luaOlder
+, isLua51
+, isLua52
+, ...
+} @ args:
+with self;
+rec {
+EOM
+
+read -d '' -r FOOTER <<'EOM'
+}
+/* GENERATED */
+EOM
+
+set -e
+
+
+function convert_pkg () {
+    pkg="$1"
+	server=""
+	if [ ! -z "$2" ]; then
+		server=" --server=$2"
+	fi
+
+    echo "looking at $pkg from server $server" >&2
+    drv=$(luarocks convert2nix $server "$pkg")
+    if [ $? -gt 0 ]; then
+        echo "Failed to convert $pkg" >&2
+        echo "$drv" >&2
+    else
+        echo "$drv" | tee -a "$TMP_FILE"
+    fi
+}
+
+# list of packages
+source maintainers/scripts/lua_packages.sh
+
+# params needed when called via callPackage
+echo "$HEADER" | tee $TMP_FILE
+
+if [ ! -z $PACKAGE ]; then
+    convert_pkg "$PACKAGE" "${pkg_list[$PACKAGE]}"
+else
+    for pkg_name in "${!pkg_list[@]}";
+    do
+        convert_pkg $pkg_name "${pkg_list[$pkg_name]}"
+    done
+fi
+# close the set
+echo "$FOOTER" | tee -a "$TMP_FILE"
+
+cp "$TMP_FILE" "$GENERATED_NIXFILE"
diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
index 089e9f769f0a..d6f3adca3c5c 100644
--- a/nixos/modules/services/x11/window-managers/awesome.nix
+++ b/nixos/modules/services/x11/window-managers/awesome.nix
@@ -6,11 +6,6 @@ let
 
   cfg = config.services.xserver.windowManager.awesome;
   awesome = cfg.package;
-  getLuaPath = lib : dir : "${lib}/${dir}/lua/${pkgs.luaPackages.lua.luaversion}";
-  makeSearchPath = lib.concatMapStrings (path:
-    " --search " + (getLuaPath path "share") +
-    " --search " + (getLuaPath path "lib")
-  );
 in
 
 {
@@ -49,18 +44,21 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = let
+      awesome_custom = awesome.override({inherit (cfg) luaModules;});
+    in
+    mkIf cfg.enable {
 
     services.xserver.windowManager.session = singleton
       { name = "awesome";
         start =
           ''
-            ${awesome}/bin/awesome ${lib.optionalString cfg.noArgb "--no-argb"} ${makeSearchPath cfg.luaModules} &
+            ${awesome_custom}/bin/awesome ${lib.optionalString cfg.noArgb "--no-argb"} &
             waitPID=$!
           '';
       };
 
-    environment.systemPackages = [ awesome ];
+    environment.systemPackages = [ awesome_custom ];
 
   };
 }
diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index a3580b1afa7a..97c7b6f6a4fe 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -3,13 +3,23 @@
 , unibilium, xsel, gperf
 , libvterm-neovim
 , withJemalloc ? true, jemalloc
+, glibcLocales ? null, procps ? null
+, withDev ? true
+, doCheck ? false
+, lua
+, python
 }:
 
 with stdenv.lib;
 
 let
-
-  neovim = stdenv.mkDerivation rec {
+  neovimLuaEnv = lua.withPackages(ps:
+    (with ps; [ mpack lpeg luabitop ]
+    ++ optionals doCheck [ nvim-client luv coxpcall busted luafilesystem penlight  ]
+    ++ optionals withDev [ luacheck ]
+    ));
+in
+  stdenv.mkDerivation rec {
     name = "neovim-unwrapped-${version}";
     version = "0.3.4";
 
@@ -29,27 +39,38 @@ let
       ncurses
       libvterm-neovim
       unibilium
-      luaPackages.lua
       gperf
+      neovimLuaEnv
     ] ++ optional withJemalloc jemalloc
       ++ optional stdenv.isDarwin libiconv
-      ++ lualibs;
+      ++ lualibs
+      ++ optionals doCheck [ glibcLocales procps ]
+    ;
+
+    inherit doCheck;
+
+    # to be exhaustive, one could run
+    # make oldtests too
+    checkPhase = ''
+      make functionaltest
+    '';
 
     nativeBuildInputs = [
       cmake
       gettext
       pkgconfig
-    ];
-
-    LUA_PATH = stdenv.lib.concatStringsSep ";" (map luaPackages.getLuaPath lualibs);
-    LUA_CPATH = stdenv.lib.concatStringsSep ";" (map luaPackages.getLuaCPath lualibs);
-
-    lualibs = [ luaPackages.mpack luaPackages.lpeg luaPackages.luabitop ];
+    ]
+      ++ optional withDev python
+    ;
 
     cmakeFlags = [
-      "-DLUA_PRG=${luaPackages.lua}/bin/lua"
+      "-DLUA_PRG=${neovimLuaEnv}/bin/lua"
       "-DGPERF_PRG=${gperf}/bin/gperf"
-    ];
+    ]
+    # for now don't support luajit
+    ++ optional (true) "-DPREFER_LUA=ON"
+    ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
+    ;
 
     # triggers on buffer overflow bug while running tests
     hardeningDisable = [ "fortify" ];
@@ -90,7 +111,4 @@ let
       # https://nix-cache.s3.amazonaws.com/log/9ahcb52905d9d417zsskjpc331iailpq-neovim-unwrapped-0.2.2.drv
       broken = stdenv.isAarch64;
     };
-  };
-
-in
-  neovim
+  }
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 3dd3710da772..b0aa430981cf 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -102,7 +102,6 @@ let
     passthru = { unwrapped = neovim; };
 
     meta = neovim.meta // {
-      description = neovim.meta.description;
       hydraPlatforms = [];
       # prefer wrapper over the package
       priority = (neovim.meta.priority or 0) - 1;
diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
index 7825188fea9b..21c05d316475 100644
--- a/pkgs/applications/editors/vis/default.nix
+++ b/pkgs/applications/editors/vis/default.nix
@@ -3,6 +3,9 @@
 , acl ? null, libselinux ? null
 }:
 
+let
+  luaEnv = lua.withPackages(ps: [ps.lpeg]);
+in
 stdenv.mkDerivation rec {
   name = "vis-${version}";
   version  = "0.5";
@@ -19,8 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ncurses
     libtermkey
-    lua
-    lpeg
+    luaEnv
   ] ++ stdenv.lib.optionals stdenv.isLinux [
     acl
     libselinux
@@ -30,16 +32,12 @@ stdenv.mkDerivation rec {
     patchShebangs ./configure
   '';
 
-  LUA_CPATH="${lpeg}/lib/lua/${lua.luaversion}/?.so;";
-  LUA_PATH="${lpeg}/share/lua/${lua.luaversion}/?.lua";
 
   postInstall = ''
     mkdir -p "$out/share/applications"
     cp $desktopItem/share/applications/* $out/share/applications
     echo wrapping $out/bin/vis with runtime environment
     wrapProgram $out/bin/vis \
-      --prefix LUA_CPATH ';' "${lpeg}/lib/lua/${lua.luaversion}/?.so" \
-      --prefix LUA_PATH ';' "${lpeg}/share/lua/${lua.luaversion}/?.lua" \
       --prefix VIS_PATH : "\$HOME/.config:$out/share/vis"
   '';
 
diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index f55d129df21f..9d2cd8ea9a0f 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -4,7 +4,7 @@
 
 let
   lualibs = [luafilesystem];
-  getPath       = lib : type : "${lib}/lib/lua/${lua5.luaversion}/?.${type};${lib}/share/lua/${lua5.luaversion}/?.${type}";
+  getPath       = lib : type : "${lib}/lib/lua/${lua5.majorVersion}/?.${type};${lib}/share/lua/${lua5.majorVersion}/?.${type}";
   getLuaPath    = lib : getPath lib "lua";
   getLuaCPath   = lib : getPath lib "so";
   luaPath       = stdenv.lib.concatStringsSep ";" (map getLuaPath lualibs);
diff --git a/pkgs/applications/science/machine-learning/torch/torch-distro.nix b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
index 9c4f24021430..dc5ee05e66f2 100644
--- a/pkgs/applications/science/machine-learning/torch/torch-distro.nix
+++ b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
@@ -38,6 +38,8 @@ let
           (lib.concatMap (d : if d ? runtimeDeps then d.runtimeDeps else []) luadeps) ++
           [ lua coreutils ];
 
+        # some packages (sundown/optim) install themselves into INCDIR/LIBDIR
+        # so it needs to be $out else it is not writable
         mkcfg = ''
           export LUAROCKS_CONFIG=config.lua
           cat >config.lua <<EOF
@@ -48,8 +50,8 @@ let
 
             variables = {
               LUA_BINDIR = "$out/bin";
-              LUA_INCDIR = "$out/include";
-              LUA_LIBDIR = "$out/lib/lua/${lua.luaversion}";
+              LUA_INCDIR = "${lua}/include";
+              LUA_LIBDIR = "$out/lib/lua/${lua.majorVersion}";
             };
           EOF
         '';
@@ -78,9 +80,9 @@ let
               --suffix LD_LIBRARY_PATH ';' "${lib.makeLibraryPath runtimeDeps_}" \
               --suffix PATH ';' "${lib.makeBinPath runtimeDeps_}" \
               --suffix LUA_PATH ';' "\"$LUA_PATH\"" \
-              --suffix LUA_PATH ';' "\"$out/share/lua/${lua.luaversion}/?.lua;$out/share/lua/${lua.luaversion}/?/init.lua\"" \
+              --suffix LUA_PATH ';' "\"$out/share/lua/${lua.majorVersion}/?.lua;$out/share/lua/${lua.majorVersion}/?/init.lua\"" \
               --suffix LUA_CPATH ';' "\"$LUA_CPATH\"" \
-              --suffix LUA_CPATH ';' "\"$out/lib/lua/${lua.luaversion}/?.so;$out/lib/lua/${lua.luaversion}/?/init.so\""
+              --suffix LUA_CPATH ';' "\"$out/lib/lua/${lua.majorVersion}/?.so;$out/lib/lua/${lua.majorVersion}/?/init.so\""
           done
 
           eval "$postInstall"
@@ -129,11 +131,17 @@ let
       meta.broken = true;
     };
 
+    # look for lua.h
     sundown = buildLuaRocks rec {
       name = "sundown";
       src = "${distro_src}/pkg/sundown";
       rockspec = "rocks/${name}-scm-1.rockspec";
       meta.broken = true; # 2018-04-11
+      preBuild = ''
+        # export CFLAGS=-I${lua}/include
+        mkdir -p $out
+        cp -r ${lua}/include $out
+      '';
     };
 
     cwrap = buildLuaRocks rec {
@@ -303,7 +311,7 @@ let
       };
 
       preConfigure = ''
-        cmakeFlags="-DLUA_LIBRARY=${lua}/lib/lua/${lua.luaversion} -DINSTALL_CMOD=$out/lib/lua/${lua.luaversion} -DINSTALL_MOD=$out/lib/lua/${lua.luaversion}"
+        cmakeFlags="-DLUA_LIBRARY=${lua}/lib/lua/${lua.majorVersion} -DINSTALL_CMOD=$out/lib/lua/${lua.majorVersion} -DINSTALL_MOD=$out/lib/lua/${lua.majorVersion}"
       '';
 
       buildInputs = [cmake libuuid lua];
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4e4c623ca607..8bfd4e6a7161 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -92,6 +92,8 @@ let
              "http://www.freehackers.org/~tnagy/release/waf-${wafVersion}" ];
     sha256 = "0j7sbn3w6bgslvwwh5v9527w3gi2sd08kskrgxamx693y0b0i3ia";
   };
+  luaEnv = lua.withPackages(ps: with ps; [ luasocket libuchardet luasocket]);
+
 in stdenv.mkDerivation rec {
   name = "mpv-${version}";
   version = "0.29.1";
@@ -139,7 +141,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     ffmpeg_4 freetype libass libpthreadstubs
-    lua luasocket libuchardet mujs
+    luaEnv
   ] ++ optional alsaSupport        alsaLib
     ++ optional archiveSupport     libarchive
     ++ optional bluraySupport      libbluray
diff --git a/pkgs/applications/video/quvi/tool.nix b/pkgs/applications/video/quvi/tool.nix
index 333f4e6ab4de..92c990a3337e 100644
--- a/pkgs/applications/video/quvi/tool.nix
+++ b/pkgs/applications/video/quvi/tool.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ lua5 curl quvi_scripts libquvi glib makeWrapper ];
   postInstall = ''
-      wrapProgram $out/bin/quvi --set LUA_PATH "${lua5_sockets}/share/lua/${lua5.luaversion}/?.lua"
+      wrapProgram $out/bin/quvi --set LUA_PATH "${lua5_sockets}/share/lua/${lua5.majorVersion}/?.lua"
   '';
 
   meta = {
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 8823daaa6d90..37c02e7304e6 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -1,13 +1,18 @@
-{ stdenv, fetchFromGitHub, luaPackages, cairo, librsvg, cmake, imagemagick, pkgconfig, gdk_pixbuf
+{ stdenv, fetchFromGitHub, cairo, librsvg, cmake, imagemagick, pkgconfig, gdk_pixbuf
 , xorg, libstartup_notification, libxdg_basedir, libpthreadstubs
 , xcb-util-cursor, makeWrapper, pango, gobject-introspection, unclutter
 , compton, procps, iproute, coreutils, curl, alsaUtils, findutils, xterm
 , which, dbus, nettools, git, asciidoc, doxygen
 , xmlto, docbook_xml_dtd_45, docbook_xsl, findXMLCatalogs
 , libxkbcommon, xcbutilxrm, hicolor-icon-theme
+, luaModules ? []
+, lua
 }:
 
-with luaPackages; stdenv.mkDerivation rec {
+let
+  luaEnv = lua.withPackages(ps: with ps; [ lgi  ] ++ luaModules);
+in
+stdenv.mkDerivation rec {
   name = "awesome-${version}";
   version = "4.2";
 
@@ -27,12 +32,13 @@ with luaPackages; stdenv.mkDerivation rec {
     pkgconfig
     xmlto docbook_xml_dtd_45
     docbook_xsl findXMLCatalogs
+    # luaEnv # not mandatory but lgi is advised
   ];
 
   propagatedUserEnvPkgs = [ hicolor-icon-theme ];
   buildInputs = [ cairo librsvg dbus gdk_pixbuf gobject-introspection
-                  git lgi libpthreadstubs libstartup_notification
-                  libxdg_basedir lua nettools pango xcb-util-cursor
+                  git libpthreadstubs libstartup_notification
+                  libxdg_basedir luaEnv nettools pango xcb-util-cursor
                   xorg.libXau xorg.libXdmcp xorg.libxcb xorg.libxshmfence
                   xorg.xcbutil xorg.xcbutilimage xorg.xcbutilkeysyms
                   xorg.xcbutilrenderutil xorg.xcbutilwm libxkbcommon
@@ -42,14 +48,13 @@ with luaPackages; stdenv.mkDerivation rec {
   cmakeFlags = "-DOVERRIDE_VERSION=${version}";
 
   GI_TYPELIB_PATH = "${pango.out}/lib/girepository-1.0";
-  LUA_CPATH = "${lgi}/lib/lua/${lua.luaversion}/?.so";
-  LUA_PATH  = "${lgi}/share/lua/${lua.luaversion}/?.lua;${lgi}/share/lua/${lua.luaversion}/lgi/?.lua";
 
+  # TODO revisit
   postInstall = ''
     wrapProgram $out/bin/awesome \
       --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --add-flags '--search ${lgi}/lib/lua/${lua.luaversion}' \
-      --add-flags '--search ${lgi}/share/lua/${lua.luaversion}' \
+      --add-flags '--search ''${LUA_PATH}' \
+      --add-flags '--search ''${LUA_CPATH}' \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
       --prefix PATH : "${stdenv.lib.makeBinPath [ compton unclutter procps iproute coreutils curl alsaUtils findutils xterm ]}"
 
diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
index 80d04080aac3..66df2268bb66 100644
--- a/pkgs/development/compilers/terra/default.nix
+++ b/pkgs/development/compilers/terra/default.nix
@@ -33,7 +33,11 @@ stdenv.mkDerivation rec {
     EOF
 
     mkdir -p build
+    # we need to copy this specific version else the Makefile attempts to fetch it
     cp ${luajitSrc} build/${luajitArchive}
+    # prepend jit folder
+    export LUA_PATH='build/share/luajit-2.0.4/?.lua'
+    export LUA_CPATH='build/share/luajit-2.0.4/?.so'
   '';
 
   installPhase = ''
diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index 09af492490cf..c638a6e9ac79 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -1,4 +1,10 @@
-{ stdenv, fetchurl, readline }:
+{ stdenv, fetchurl, fetchpatch, readline
+, hostPlatform, makeWrapper
+, lua-setup-hook, callPackage
+, self
+, getLuaPath, getLuaCPath
+, luaPackages, packageOverrides ? (self: super: {})
+}:
 
 let
   dsoPatch = fetchurl {
@@ -9,8 +15,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
-  version = "5.1.5";
-  luaversion = "5.1";
+  majorVersion = "5.1";
+  version = "${majorVersion}.5";
+
+  # helper functions for dealing with LUA_PATH and LUA_CPATH
+  LuaPathSearchPaths    = getLuaPath majorVersion;
+  LuaCPathSearchPaths   = getLuaCPath majorVersion;
+  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
@@ -39,6 +50,17 @@ stdenv.mkDerivation rec {
     rmdir $out/{share,lib}/lua/5.1 $out/{share,lib}/lua
   '';
 
+  passthru = let
+    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
+  in rec {
+    buildEnv = callPackage ./wrapper.nix { lua=self;
+    inherit (luaPackages) requiredLuaModules;
+    };
+    withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
+    pkgs = luaPackages;
+    interpreter = "${self}/bin/lua";
+  };
+
   meta = {
     homepage = http://www.lua.org;
     description = "Powerful, fast, lightweight, embeddable scripting language";
diff --git a/pkgs/development/interpreters/lua-5/5.2.darwin.patch b/pkgs/development/interpreters/lua-5/5.2.darwin.patch
index be0e206bbfc7..b314bd2abac3 100644
--- a/pkgs/development/interpreters/lua-5/5.2.darwin.patch
+++ b/pkgs/development/interpreters/lua-5/5.2.darwin.patch
@@ -15,8 +15,8 @@ index d2c7db4..dc107b3 100644
  	cd src && $(INSTALL_DATA) $(TO_INC) $(INSTALL_INC)
  	cd src && $(INSTALL_DATA) $(TO_LIB) $(INSTALL_LIB)
  	cd doc && $(INSTALL_DATA) $(TO_MAN) $(INSTALL_MAN)
-+	ln -s -f liblua.${version}.dylib $(INSTALL_LIB)/liblua.${luaversion}.dylib
-+	ln -s -f liblua.${luaversion}.dylib $(INSTALL_LIB)/liblua.dylib
++	ln -s -f liblua.${version}.dylib $(INSTALL_LIB)/liblua.${majorVersion}.dylib
++	ln -s -f liblua.${majorVersion}.dylib $(INSTALL_LIB)/liblua.dylib
  
  uninstall:
  	cd src && cd $(INSTALL_BIN) && $(RM) $(TO_BIN)
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index a8badf647c0c..5db774f69338 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -1,4 +1,13 @@
-{ stdenv, fetchurl, readline, compat ? false }:
+{ stdenv, fetchurl, readline
+# compiles compatibility layer with lua5.1
+, compat ? false
+, hostPlatform
+, makeWrapper
+, lua-setup-hook, callPackage
+, self
+, getLuaPath, getLuaCPath
+, luaPackages, packageOverrides ? (self: super: {})
+}:
 
 let
   dsoPatch = fetchurl {
@@ -12,6 +21,12 @@ stdenv.mkDerivation rec {
   luaversion = "5.2";
   version = "${luaversion}.4";
 
+  # helper functions for dealing with LUA_PATH and LUA_CPATH
+  LuaPathSearchPaths    = getLuaPath majorVersion;
+  LuaCPathSearchPaths   = getLuaCPath majorVersion;
+
+  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
     sha256 = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
@@ -21,14 +36,29 @@ stdenv.mkDerivation rec {
 
   patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else [ dsoPatch ];
 
+
+  passthru = let
+    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
+  in rec {
+    # executable = "${libPrefix}m";
+    buildEnv = callPackage ./wrapper.nix { lua = self;
+    inherit (luaPackages) requiredLuaModules;
+    };
+    withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
+    pkgs = luaPackages;
+    interpreter = "${self}/bin/lua";
+  };
+
+  enableParallelBuilding = true;
+
   configurePhase =
     if stdenv.isDarwin
     then ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version}  CC="$CC" )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${majorVersion} CC="$CC")
     installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.${version}.dylib" INSTALL_DATA='cp -d' )
   '' else ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB" )
-    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}" INSTALL_DATA='cp -d' )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB")
+    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${majorVersion} liblua.so.${version}" INSTALL_DATA='cp -d' )
   '';
 
   postInstall = ''
diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index eb34391e1993..2c5e998fbed5 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -1,9 +1,22 @@
-{ stdenv, fetchurl, readline, compat ? false }:
+{ stdenv, fetchurl, readline, compat ? false
+, hostPlatform
+, makeWrapper
+, lua-setup-hook, callPackage
+, self
+, getLuaPath, getLuaCPath
+, luaPackages, packageOverrides ? (self: super: {})
+}:
 
 stdenv.mkDerivation rec {
   name = "lua-${version}";
-  luaversion = "5.3";
-  version = "${luaversion}.5";
+  majorVersion = "5.3";
+  version = "${majorVersion}.4";
+
+  # helper functions for dealing with LUA_PATH and LUA_CPATH
+  LuaPathSearchPaths    = getLuaPath majorVersion;
+  LuaCPathSearchPaths   = getLuaCPath majorVersion;
+  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+
 
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
@@ -17,11 +30,11 @@ stdenv.mkDerivation rec {
   configurePhase =
     if stdenv.isDarwin
     then ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version}  CC="$CC" )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC")
     installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.${version}.dylib" INSTALL_DATA='cp -d' )
   '' else ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB" )
-    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}" INSTALL_DATA='cp -d' )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB")
+    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${majorVersion} liblua.so.${version}" INSTALL_DATA='cp -d' )
     cat ${./lua-5.3-dso.make} >> src/Makefile
     sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
   '';
@@ -33,7 +46,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p "$out/share/doc/lua" "$out/lib/pkgconfig"
     mv "doc/"*.{gif,png,css,html} "$out/share/doc/lua/"
-    rmdir $out/{share,lib}/lua/${luaversion} $out/{share,lib}/lua
+    rmdir $out/{share,lib}/lua/${majorVersion} $out/{share,lib}/lua
     mkdir -p "$out/lib/pkgconfig"
     cat >"$out/lib/pkgconfig/lua.pc" <<EOF
     prefix=$out
@@ -54,6 +67,18 @@ stdenv.mkDerivation rec {
     ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${luaversion}.pc"
   '';
 
+  passthru = let
+    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
+  in rec {
+    # executable = "${libPrefix}m";
+    buildEnv = callPackage ./wrapper.nix { lua = self;
+    inherit (luaPackages) requiredLuaModules;
+    };
+    withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
+    pkgs = luaPackages;
+    interpreter = "${self}/bin/lua";
+  };
+
   meta = {
     homepage = http://www.lua.org;
     description = "Powerful, fast, lightweight, embeddable scripting language";
diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
new file mode 100644
index 000000000000..71f83fa8041a
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -0,0 +1,179 @@
+# Generic builder for lua packages
+{ lib
+, lua
+, stdenv
+, wrapLua
+, unzip
+, writeText
+# Whether the derivation provides a lua module or not.
+, toLuaModule
+}:
+
+{
+name ? "${attrs.pname}-${attrs.version}"
+
+, version
+
+# by default prefix `name` e.g. "lua5.2-${name}"
+, namePrefix ? "lua" + lua.majorVersion + "-"
+
+# Dependencies for building the package
+, buildInputs ? []
+
+# Dependencies needed for running the checkPhase.
+# These are added to buildInputs when doCheck = true.
+, checkInputs ? []
+
+# propagate build dependencies so in case we have A -> B -> C,
+# C can import package A propagated by B
+, propagatedBuildInputs ? []
+, propagatedNativeBuildInputs ? []
+
+# used to disable derivation, useful for specific lua versions
+, disabled ? false
+
+# Additional arguments to pass to the makeWrapper function, which wraps
+# generated binaries.
+, makeWrapperArgs ? []
+, external_deps ? propagatedBuildInputs ++ buildInputs
+
+# Skip wrapping of lua programs altogether
+, dontWrapLuaPrograms ? false
+
+, meta ? {}
+
+, passthru ? {}
+, doCheck ? false
+, preShellHook ? ""
+, postShellHook ? ""
+
+# appended to luarocks generated config
+# in peculiar variables like { EVENT_INCDIR } can be useful to work around
+# luarocks limitations, ie, luarocks consider include/lib folders to be subfolders of the same package in external_deps_dirs
+# as explained in https://github.com/luarocks/luarocks/issues/766
+, extraConfig ? ""
+
+# relative to srcRoot, path to the rockspec to use
+, rockspecFilename ?  "../*.rockspec"
+
+, ... } @ attrs:
+
+
+# Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
+if disabled
+then throw "${name} not supported for interpreter ${lua}"
+else
+
+let
+
+  deps_dirs= lib.concatStringsSep ", " (
+    map (x: "\"${builtins.toString x}\"") external_deps
+  );
+
+  # TODO
+  # - add rocktrees (look at torch-distro.nix/https://github.com/luarocks/luarocks/wiki/Config-file-format)
+  # - silence warnings
+  luarocks_config = "luarocksConfig";
+  luarocks_content = ''
+    local_cache = ""
+    -- array of strings
+    external_deps_dirs = {
+    ${deps_dirs}
+    }
+    rocks_trees = {
+    }
+    ${extraConfig}
+  '';
+
+in
+toLuaModule ( lua.stdenv.mkDerivation (
+builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
+
+  name = namePrefix + name;
+
+  buildInputs = [ wrapLua lua.pkgs.luarocks ]
+    ++ buildInputs
+    ++ lib.optionals doCheck checkInputs
+    ;
+
+  # propagate lua to active setup-hook in nix-shell
+  propagatedBuildInputs = propagatedBuildInputs ++ [ lua ];
+  doCheck = false;
+
+  # that works only for src.rock
+  setSourceRoot= let
+    name_only=(builtins.parseDrvName name).name;
+    in ''
+    # format is rockspec_basename/source_basename
+    # rockspec can set it via spec.source.dir
+    folder=$(find . -mindepth 2 -maxdepth 2 -type d -path '*${name_only}*/*'|head -n1)
+    sourceRoot=$folder
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cat > ${luarocks_config} <<EOF
+    ${luarocks_content}
+    EOF
+    export LUAROCKS_CONFIG=$PWD/${luarocks_config};
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    echo "Using LUAROCKS_CONFIG=$LUAROCKS_CONFIG"
+
+    LUAROCKS=luarocks
+    if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+        LUAROCKS="$LUAROCKS --verbose"
+    fi
+
+    patchShebangs .
+
+    runHook postBuild
+  '';
+
+  postFixup = lib.optionalString (!dontWrapLuaPrograms) ''
+    wrapLuaPrograms
+  '' + attrs.postFixup or '''';
+
+  shellHook = attrs.shellHook or ''
+    ${preShellHook}
+    echo "shellHook triggered"
+    ${postShellHook}
+  '';
+
+
+  installPhase = attrs.installPhase or ''
+    runHook preInstall
+
+    # luarocks make assumes sources are available in cwd
+    # After the build is complete, it also installs the rock.
+    # If no argument is given, it looks for a rockspec in the current directory
+    # but some packages have several rockspecs in their source directory so
+    # we force the use of the upper level since it is
+    # the sole rockspec in that folder
+    # maybe we could reestablish dependency checking via passing --rock-trees
+    $LUAROCKS make --deps-mode=none --tree $out ${rockspecFilename}
+
+    # to prevent collisions when creating environments
+    # also added -f as it doesn't always exist
+    # don't remove the whole directory as
+    rm -rf $out/lib/luarocks/rocks/manifest
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit lua; # The lua interpreter
+  } // passthru;
+
+  meta = with lib.maintainers; {
+    platforms = lua.meta.platforms;
+    # add extra maintainer(s) to every package
+    maintainers = (meta.maintainers or []) ++ [ ];
+  } // meta;
+}))
diff --git a/pkgs/development/interpreters/lua-5/build-rocks.nix b/pkgs/development/interpreters/lua-5/build-rocks.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/interpreters/lua-5/build-rockspec.nix b/pkgs/development/interpreters/lua-5/build-rockspec.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/interpreters/lua-5/filesystem.nix b/pkgs/development/interpreters/lua-5/filesystem.nix
index 7aa41e95cc9b..09ce9c54858f 100644
--- a/pkgs/development/interpreters/lua-5/filesystem.nix
+++ b/pkgs/development/interpreters/lua-5/filesystem.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   preBuild = ''
     makeFlagsArray=(
       PREFIX=$out
-      LUA_LIBDIR="$out/lib/lua/${lua5.luaversion}"
+      LUA_LIBDIR="$out/lib/lua/${lua5.majorVersion}"
       LUA_INC="-I${lua5}/include");
   '';
 
diff --git a/pkgs/development/interpreters/lua-5/setup-hook.nix b/pkgs/development/interpreters/lua-5/setup-hook.nix
new file mode 100644
index 000000000000..e1c826c30821
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/setup-hook.nix
@@ -0,0 +1,15 @@
+{ runCommand, lib}:
+
+LuaPathSearchPaths: LuaCPathSearchPaths:
+
+let
+  hook = ./setup-hook.sh;
+in runCommand "lua-setup-hook.sh" {
+  # hum doesn't seem to like caps !! BUG ?
+  luapathsearchpaths=lib.escapeShellArgs LuaPathSearchPaths;
+  luacpathsearchpaths=lib.escapeShellArgs LuaCPathSearchPaths;
+} ''
+  cp ${hook} hook.sh
+  substituteAllInPlace hook.sh
+  mv hook.sh $out
+''
diff --git a/pkgs/development/interpreters/lua-5/setup-hook.sh b/pkgs/development/interpreters/lua-5/setup-hook.sh
new file mode 100644
index 000000000000..05c32c86bed3
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/setup-hook.sh
@@ -0,0 +1,72 @@
+# set -e
+
+nix_print() {
+    if (( "${NIX_DEBUG:-0}" >= $1 )); then
+        echo "$2"
+    fi
+}
+
+nix_debug() {
+    nix_print 3 "$1"
+}
+
+nix_error() {
+    nix_print 1 "$1"
+}
+
+nix_warn() {
+    nix_print 2 "$1"
+}
+addToLuaSearchPathWithCustomDelimiter() {
+    local delimiter="$1"
+    local varName="$2"
+    local pattern="$3"
+    # delete longest match starting from '?'
+    local topDir="${pattern%%\?*}"
+
+    # export only if the folder exists else LUA_PATH grows too big
+    if  [ -d "$topDir" ]; then
+        export "${varName}=${!varName:+${!varName}${delimiter}}${pattern}"
+    fi
+}
+
+addToLuaSearchPath() {
+    addToLuaSearchPathWithCustomDelimiter ";" "$@"
+}
+
+startLuaEnvHook() {
+    addToLuaPath "$1"
+    # echo "LUA_PATH=$LUA_PATH"
+    # echo "LUA_CPATH=$LUA_CPATH"
+    # echo "program_LUA_PATH=$program_LUA_PATH"
+    # echo "program_LUA_CPATH=$program_LUA_CPATH"
+}
+
+# Adds the lib and bin directories to the LUA_PATH and PATH variables,
+# respectively. Recurses on any paths declared in
+# `propagated-native-build-inputs`, while avoiding duplicating paths by
+# flagging the directories it has visited in `luaPathsSeen`.
+addToLuaPath() {
+    local dir="$1"
+    # echo " PATTERNS list $dir  @luapathsearchpaths@"
+
+    if [[ ! -d "$dir" ]]; then
+        echo "$dir not a directory abort"
+        return 0
+    fi
+    cd $dir
+    for pattern in @luapathsearchpaths@;
+    do
+        addToLuaSearchPath LUA_PATH "$PWD/$pattern"
+    done
+
+    # LUA_CPATH
+    for pattern in @luacpathsearchpaths@;
+    do
+        addToLuaSearchPath LUA_CPATH "$PWD/$pattern"
+    done
+    cd -
+}
+
+addEnvHooks "$hostOffset" startLuaEnvHook
+
diff --git a/pkgs/development/interpreters/lua-5/sockets.nix b/pkgs/development/interpreters/lua-5/sockets.nix
index d8a789e9209e..bebbeeedad72 100644
--- a/pkgs/development/interpreters/lua-5/sockets.nix
+++ b/pkgs/development/interpreters/lua-5/sockets.nix
@@ -8,10 +8,10 @@ stdenv.mkDerivation rec {
       sha256 = "19ichkbc4rxv00ggz8gyf29jibvc2wq9pqjik0ll326rrxswgnag";
   };
 
-  luaver = lua5.luaversion;
+  luaver = lua5.majorVersion;
   patchPhase = ''
-      sed -e "s,^INSTALL_TOP_SHARE.*,INSTALL_TOP_SHARE=$out/share/lua/${lua5.luaversion}," \
-          -e "s,^INSTALL_TOP_LIB.*,INSTALL_TOP_LIB=$out/lib/lua/${lua5.luaversion}," \
+      sed -e "s,^INSTALL_TOP_SHARE.*,INSTALL_TOP_SHARE=$out/share/lua/${lua5.majorVersion}," \
+          -e "s,^INSTALL_TOP_LIB.*,INSTALL_TOP_LIB=$out/lib/lua/${lua5.majorVersion}," \
           -i config
   '';
 
diff --git a/pkgs/development/interpreters/lua-5/with-packages.nix b/pkgs/development/interpreters/lua-5/with-packages.nix
new file mode 100644
index 000000000000..0e0fbd397358
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/with-packages.nix
@@ -0,0 +1,4 @@
+{ buildEnv, luaPackages }:
+
+# this is a function that returns a function that returns an environment
+f: let packages = f luaPackages; in buildEnv.override { extraLibs = packages; }
diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
new file mode 100644
index 000000000000..8bb9f9e4d874
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/wrap-lua.nix
@@ -0,0 +1,19 @@
+{ lib
+, lua
+, makeSetupHook
+, makeWrapper
+}:
+
+with lib;
+
+# defined in trivial-builders.nix
+# imported as wrapLua in lua-packages.nix and pased to build-lua-derivation to be used as buildInput
+makeSetupHook {
+      deps = makeWrapper;
+      substitutions.executable = lua.interpreter;
+      substitutions.lua = lua;
+      substitutions.LuaPathSearchPaths = lib.escapeShellArgs lua.LuaPathSearchPaths;
+      substitutions.LuaCPathSearchPaths = lib.escapeShellArgs lua.LuaPathSearchPaths;
+
+} ./wrap.sh
+
diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
new file mode 100644
index 000000000000..de4054ac0171
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -0,0 +1,104 @@
+# Wrapper around wrapLuaProgramsIn, below. The $luaPath
+# variable is passed in from the buildLuaPackage function.
+set -e
+
+wrapLuaPrograms() {
+    wrapLuaProgramsIn "$out/bin" "$out $luaPath"
+}
+
+# Builds environment variables like LUA_PATH and PATH walking through closure
+# of dependencies.
+buildLuaPath() {
+    local luaPath="$1"
+    local path
+
+    # Create an empty table of paths (see doc on _addToLuaPath
+    # for how this is used). Build up the program_PATH and program_LUA_PATH
+    # variables.
+    declare -A luaPathsSeen=()
+    program_LUA_PATH=
+    program_LUA_CPATH=
+    program_PATH=
+    luaPathsSeen["@lua@"]=1
+    addToLuaSearchPath program_PATH @lua@/bin
+    for path in $luaPath; do
+        addToLuaPath "$path"
+    done
+}
+
+
+# with an executable shell script which will set some environment variables
+# and then call into the original binary (which has been given a .wrapped
+# suffix).
+# luaPath is a list of directories
+wrapLuaProgramsIn() {
+    local dir="$1"
+    local luaPath="$2"
+    local f
+
+    buildLuaPath "$luaPath"
+
+    # Find all regular files in the output directory that are executable.
+    if [ -d "$dir" ]; then
+
+        nix_debug "wrapping programs in [$dir]"
+
+        find "$dir" -type f -perm -0100 -print0 | while read -d "" f; do
+            # Rewrite "#! .../env lua" to "#! /nix/store/.../lua".
+            # Strip suffix, like "3" or "2.7m" -- we don't have any choice on which
+            # Lua to use besides one with this hook anyway.
+            if head -n1 "$f" | grep -q '#!.*/env.*\(lua\)'; then
+                echo "we found a call to lua, replacing"
+                sed -i "$f" -e "1 s^.*/env[ ]*\(lua\)[^ ]*^#! @executable@^"
+            fi
+
+            # wrapProgram creates the executable shell script described
+            # above. The script will set LUA_PATH and PATH variables.!
+            # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
+            local -a wrap_args=("$f"
+                --prefix PATH ':' "$program_PATH"
+                --prefix LUA_PATH ';' "$program_LUA_PATH"
+                --prefix LUA_CPATH ';' "$program_LUA_CPATH"
+            )
+
+            # Add any additional arguments provided by makeWrapperArgs
+            # argument to buildLuaPackage.
+            # makeWrapperArgs
+            local -a user_args="($makeWrapperArgs)"
+            local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")
+
+            # see setup-hooks/make-wrapper.sh
+            wrapProgram "${wrapProgramArgs[@]}"
+
+        done
+    fi
+}
+
+addToLuaSearchPath() {
+    addToLuaSearchPathWithCustomDelimiter ";" "$@"
+}
+
+
+# Adds the lib and bin directories to the LUA_PATH and PATH variables,
+# respectively. Recurses on any paths declared in
+# `propagated-native-build-inputs`, while avoiding duplicating paths by
+# flagging the directories it has visited in `luaPathsSeen`.
+_addToLuaPath() {
+    local dir="$1"
+    # Stop if we've already visited here.
+    if [ -n "${luaPathsSeen[$dir]}" ]; then
+        return;
+    fi
+    luaPathsSeen[$dir]=1
+
+    addToLuaPath "$dir"
+
+    # Inspect the propagated inputs (if they exist) and recur on them.
+    local prop="$dir/nix-support/propagated-native-build-inputs"
+    if [ -e "$prop" ]; then
+        local new_path
+        for new_path in $(cat $prop); do
+            _addToLuaPath "$new_path"
+        done
+    fi
+}
diff --git a/pkgs/development/interpreters/lua-5/wrapper.nix b/pkgs/development/interpreters/lua-5/wrapper.nix
new file mode 100644
index 000000000000..ef4329eb6ff3
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/wrapper.nix
@@ -0,0 +1,72 @@
+{ stdenv, lua, buildEnv, makeWrapper
+, extraLibs ? []
+, extraOutputsToInstall ? []
+, postBuild ? ""
+, ignoreCollisions ? false
+, lib
+, requiredLuaModules
+}:
+
+# Create a lua executable that knows about additional packages.
+let
+  env = let
+    paths =  requiredLuaModules (extraLibs ++ [ lua ] );
+  in buildEnv {
+    name = "${lua.name}-env";
+
+    inherit paths;
+    inherit ignoreCollisions;
+    extraOutputsToInstall = [ "out" ] ++ extraOutputsToInstall;
+
+    # we create wrapper for the binaries in the different packages
+    postBuild = ''
+
+      . "${makeWrapper}/nix-support/setup-hook"
+
+      # get access to lua functions
+      . ${lua}/nix-support/setup-hook
+
+      if [ -L "$out/bin" ]; then
+          unlink "$out/bin"
+      fi
+      mkdir -p "$out/bin"
+
+      addToLuaPath $out
+
+      # take every binary from lua packages and put them into the env
+      for path in ${stdenv.lib.concatStringsSep " " paths}; do
+        echo "looking for binaries in path = $path"
+        if [ -d "$path/bin" ]; then
+          cd "$path/bin"
+          for prg in *; do
+            if [ -f "$prg" ]; then
+              rm -f "$out/bin/$prg"
+              if [ -x "$prg" ]; then
+                echo "Making wrapper $prg"
+                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --suffix LUA_PATH ';' "$LUA_PATH"   --suffix LUA_CPATH ';' "$LUA_CPATH"
+              fi
+            fi
+          done
+        fi
+      done
+    '' + postBuild;
+
+    inherit (lua) meta;
+
+    passthru = lua.passthru // {
+      interpreter = "${env}/bin/lua";
+      inherit lua;
+      env = stdenv.mkDerivation {
+        name = "interactive-${lua.name}-environment";
+        nativeBuildInputs = [ env ];
+
+        buildCommand = ''
+          echo >&2 ""
+          echo >&2 "*** lua 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
+          echo >&2 ""
+          exit 1
+        '';
+    };
+    };
+  };
+in env
diff --git a/pkgs/development/interpreters/lua-5/zip.nix b/pkgs/development/interpreters/lua-5/zip.nix
index 295f41aaa2b8..fa24bc741a69 100644
--- a/pkgs/development/interpreters/lua-5/zip.nix
+++ b/pkgs/development/interpreters/lua-5/zip.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   preBuild = ''
     makeFlagsArray=(
       PREFIX=$out
-      LUA_LIBDIR="$out/lib/lua/${lua5_1.luaversion}"
+      LUA_LIBDIR="$out/lib/lua/${lua5_1.majorVersion}"
       LUA_INC="-I${lua5_1}/include");
   '';
 
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 9ee628f498ee..89e4cd3d98bc 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -1,71 +1,78 @@
-{ stdenv, lib, fetchurl }:
-rec {
-
-  luajit = luajit_2_1;
-
-  luajit_2_0 = generic {
-    version = "2.0.5";
-    isStable = true;
-    sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
-    meta = genericMeta // {
-      platforms = lib.filter (p: p != "aarch64-linux") genericMeta.platforms;
-    };
-  };
-
-  luajit_2_1 = generic {
-    version = "2.1.0-beta3";
-    isStable = false;
-    sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
+{ stdenv, lib, fetchurl, hostPlatform
+, name ? "luajit-${version}"
+, isStable
+, sha256
+, version
+, extraMeta ? {}
+, makeWrapper
+, lua-setup-hook, callPackage
+, self
+, luaPackages, packageOverrides ? (self: super: {})
+}:
+stdenv.mkDerivation rec {
+  inherit name version;
+  pname = "luajit";
+  src = fetchurl {
+    url = "http://luajit.org/download/LuaJIT-${version}.tar.gz";
+    inherit sha256;
   };
 
-  genericMeta = with stdenv.lib; {
-    description = "High-performance JIT compiler for Lua 5.1";
-    homepage    = http://luajit.org;
-    license     = licenses.mit;
-    platforms   = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ thoughtpolice smironov vcunat andir ];
-  };
+  majorVersion = "5.1";
 
-  generic =
-    { version, sha256 ? null, isStable
-    , name ? "luajit-${version}"
-    , src ?
-      (fetchurl {
-        url = "http://luajit.org/download/LuaJIT-${version}.tar.gz";
-        inherit sha256;
-      })
-    , meta ? genericMeta
-    }:
+  patchPhase = ''
+    substituteInPlace Makefile \
+      --replace /usr/local "$out"
 
-    stdenv.mkDerivation rec {
-      inherit name version src meta;
+    substituteInPlace src/Makefile --replace gcc cc
+  '' + stdenv.lib.optionalString (stdenv.cc.libc != null)
+  ''
+    substituteInPlace Makefile \
+      --replace ldconfig ${stdenv.cc.libc.bin or stdenv.cc.libc}/bin/ldconfig
+  '';
 
-      luaversion = "5.1";
+  configurePhase = false;
 
-      patchPhase = ''
-        substituteInPlace Makefile \
-          --replace /usr/local "$out"
+  buildFlags = [ "amalg" ]; # Build highly optimized version
+  enableParallelBuilding = true;
 
-        substituteInPlace src/Makefile --replace gcc cc
-      '' + stdenv.lib.optionalString (stdenv.cc.libc != null)
+  installPhase   = ''
+    make install PREFIX="$out"
+    ( cd "$out/include"; ln -s luajit-*/* . )
+    ln -s "$out"/bin/luajit-* "$out"/bin/lua
+  ''
+    + stdenv.lib.optionalString (!isStable)
       ''
-        substituteInPlace Makefile \
-          --replace ldconfig ${stdenv.cc.libc.bin or stdenv.cc.libc}/bin/ldconfig
+        ln -s "$out"/bin/luajit-* "$out"/bin/luajit
       '';
 
-      configurePhase = false;
+      LuaPathSearchPaths    = [
+        "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
+        "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
+        "share/${name}/?.lua"
+      ];
+      LuaCPathSearchPaths   = [
+        "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so"
+      ];
+      setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
-      buildFlags = [ "amalg" ]; # Build highly optimized version
-      enableParallelBuilding = true;
+      passthru = let
+        luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
+      in rec {
+        # executable = "${libPrefix}m";
+        buildEnv = callPackage ../lua-5/wrapper.nix { lua = self;
+        inherit (luaPackages) requiredLuaModules;
+        };
+        withPackages = import ../lua-5/with-packages.nix { inherit buildEnv luaPackages;};
+        pkgs = luaPackages;
+        interpreter = "${self}/bin/lua";
+      };
 
-      installPhase   = ''
-        make install PREFIX="$out"
-        ( cd "$out/include"; ln -s luajit-*/* . )
-        ln -s "$out"/bin/luajit-* "$out"/bin/lua
-      ''
-        + stdenv.lib.optionalString (!isStable)
-          ''
-            ln -s "$out"/bin/luajit-* "$out"/bin/luajit
-          '';
-    };
+  meta = with stdenv.lib; extraMeta // {
+    description = "High-performance JIT compiler for Lua 5.1";
+    homepage    = http://luajit.org;
+    license     = licenses.mit;
+    platforms   = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers ; [ thoughtpolice smironov vcunat andir ];
+  };
 }
+
diff --git a/pkgs/development/libraries/torch/default.nix b/pkgs/development/libraries/torch/default.nix
index d4c61890afb1..bc25d8192222 100644
--- a/pkgs/development/libraries/torch/default.nix
+++ b/pkgs/development/libraries/torch/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec{
   buildPhase = ''
     cd ..
     export PREFIX=$out
+    for i in pkg/*
+    do
+      export LUA_PATH="$PWD/$i/?.lua''${LUA_PATH:+;$LUA_PATH}"
+    done
 
     mkdir "$out"
     sh install.sh -s
diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 5669eae96c5e..823e7c9ceb4d 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -3,13 +3,13 @@
 { buildInputs ? [], disabled ? false, ... } @ attrs:
 
 if disabled then
-  throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
+  throw "${attrs.name} not supported by interpreter lua-${lua.majorVersion}"
 else
   lua.stdenv.mkDerivation (
     {
       makeFlags = [
         "PREFIX=$(out)"
-        "LUA_LIBDIR=$(out)/lib/lua/${lua.luaversion}"
+        "LUA_LIBDIR=$(out)/lib/lua/${lua.majorVersion}"
         "LUA_INC=-I${lua}/include"
       ];
     }
@@ -17,7 +17,7 @@ else
     attrs
     //
     {
-      name = "lua${lua.luaversion}-" + attrs.name;
+      name = "lua${lua.majorVersion}-" + attrs.name;
       buildInputs = buildInputs ++ [ lua ];
 
       setupHook = writeText "setup-hook.sh" ''
diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index afe026359e53..02ba1a69d535 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -1,4 +1,13 @@
-{stdenv, fetchurl, lua, curl, makeWrapper, which, unzip}:
+{stdenv, fetchurl
+, curl, makeWrapper, which, unzip
+,lua
+# for 'luarocks pack'
+, zip
+# some packages need to be compiled with cmake
+, cmake
+# to be able to bring
+, toLuaModule
+}:
 let
   s = # Generated upstream information
   rec {
@@ -13,7 +22,7 @@ let
     lua curl makeWrapper which unzip
   ];
 in
-stdenv.mkDerivation {
+toLuaModule (stdenv.mkDerivation {
   inherit (s) name version;
   inherit buildInputs;
   src = fetchurl {
@@ -31,22 +40,34 @@ stdenv.mkDerivation {
         configureFlags="$configureFlags --with-lua-include=$lua_inc"
     fi
   '';
+
   postInstall = ''
     sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
     for i in "$out"/bin/*; do
         test -L "$i" || {
 	    wrapProgram "$i" \
-	      --prefix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?.lua" \
-	      --prefix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?/init.lua" \
+	      --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?.lua" \
+	      --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?/init.lua" \
+	      --suffix LUA_CPATH ";" "$(echo "$out"/lib/lua/*/)?.so" \
+	      --suffix LUA_CPATH ";" "$(echo "$out"/share/lua/*/)?/init.lua"
 
 	}
     done
   '';
-  meta = {
+
+  propagatedBuildInputs = [ zip unzip cmake ];
+
+  # unpack hook for src.rock files
+  setupHook = ./setup-hook.sh;
+
+  # cmake is just to compile packages wit cmake types, not luarocks itself
+  dontUseCmakeConfigure = true;
+
+  meta = with stdenv.lib; {
     inherit (s) version;
     description = ''A package manager for Lua'';
-    license = stdenv.lib.licenses.mit ;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+    license = licenses.mit ;
+    maintainers = [maintainers.raskin];
+    platforms = platforms.linux ++ platforms.darwin;
   };
-}
+})
diff --git a/pkgs/development/tools/misc/luarocks/setup-hook.sh b/pkgs/development/tools/misc/luarocks/setup-hook.sh
new file mode 100644
index 000000000000..14391e4f3744
--- /dev/null
+++ b/pkgs/development/tools/misc/luarocks/setup-hook.sh
@@ -0,0 +1,14 @@
+unpackCmdHooks+=(_trySourceRock)
+_trySourceRock() {
+
+    if ! [[ "$curSrc" =~ \.src.rock$ ]]; then return 1; fi
+
+    export PATH=${unzip}/bin:$PATH
+
+    # luarocks expects a clean <name>.rock.spec name to be the package name
+    # so we have to strip the hash
+    renamed="$(stripHash $curSrc)"
+    cp -v "$curSrc" "$renamed"
+    luarocks unpack --force "$renamed"
+}
+
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index b2015a28947a..e35763c1aee2 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
+{ stdenv, lib, fetchFromGitHub, which, sqlite, lua, perl, zlib, pkgconfig, ncurses
 , dejavu_fonts, libpng, SDL2, SDL2_image, libGLU_combined, freetype, pngcrush, advancecomp
 , tileMode ? false
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig which perl pngcrush advancecomp ];
 
   # Still unstable with luajit
-  buildInputs = [ lua5_1 zlib sqlite ncurses ]
+  buildInputs = [ lua zlib sqlite ncurses ]
                 ++ lib.optionals tileMode [ libpng SDL2 SDL2_image freetype libGLU_combined ];
 
   preBuild = ''
diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 673efb0e118d..7ee6914122b8 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,6 +1,10 @@
 { fetchurl, unzip, stdenv, makeWrapper, qtbase, yajl, libzip, hunspell
-, boost, lua5_1, luafilesystem, luazip, lrexlib, luasqlite3, qmake }:
+, boost, lua
+, qmake }:
 
+let
+  luaEnv = lua.withPackages(ps: with ps; [ luazip lrexlib luasqlite3 ]);
+in
 stdenv.mkDerivation rec {
   name = "mudlet-${version}";
   version = "3.0.0-delta";
@@ -12,24 +16,19 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper qmake ];
   buildInputs = [
-    unzip qtbase lua5_1 hunspell libzip yajl boost
-    luafilesystem luazip lrexlib luasqlite3
+    unzip qtbase hunspell libzip yajl boost
+    luaEnv
   ];
 
   preConfigure = "cd src";
 
-  installPhase = let
-    luaZipPath = "${luazip}/lib/lua/5.1/?.so";
-    luaFileSystemPath = "${luafilesystem}/lib/lua/5.1/?.so";
-    lrexlibPath = "${lrexlib}/lib/lua/5.1/?.so";
-    luasqlitePath = "${luasqlite3}/lib/lua/5.1/?.so";
-  in ''
+  installPhase = ''
     mkdir -pv $out/bin
     cp mudlet $out
     cp -r mudlet-lua $out
 
+    #
     makeWrapper $out/mudlet $out/bin/mudlet \
-      --set LUA_CPATH "${luaFileSystemPath};${luaZipPath};${lrexlibPath};${luasqlitePath}" \
       --run "cd $out";
   '';
 
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 654e565140d1..c53d2fb7a31d 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -51,7 +51,7 @@ assert luaImlib2Support    -> luaSupport && imlib2Support
 assert luaCairoSupport     -> luaSupport && toluapp != null
                                          && cairo   != null;
 assert luaCairoSupport || luaImlib2Support
-                           -> lua.luaversion == "5.1";
+                           -> lua.majorVersion == "5.1";
 
 assert wirelessSupport     -> wirelesstools != null;
 assert nvidiaSupport       -> libXNVCtrl != null;
diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index 2affc8ceff25..f582854c92db 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -1,8 +1,11 @@
-{ stdenv, fetchurl, runCommand, pkgconfig, hexdump, which
-, knot-dns, luajit, libuv, lmdb, gnutls, nettle
+{ stdenv, fetchurl, pkgconfig, hexdump, which
+, knot-dns
+, luajit
+, luajitPackages
+, libuv, lmdb, gnutls, nettle
 , cmocka, systemd, dns-root-data, makeWrapper
 , extraFeatures ? false /* catch-all if defaults aren't enough */
-, luajitPackages
+, hiredis, libmemcached
 }:
 let # un-indented, over the whole file
 
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 3138cf8dcb06..a8862680f7c0 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -1,27 +1,21 @@
 { stdenv, fetchurl, libidn, openssl, makeWrapper, fetchhg
-, lua5, luasocket, luasec, luaexpat, luafilesystem, luabitop
-, withLibevent ? true, luaevent ? null
-, withDBI ? true, luadbi ? null
+, lua5
+, withLibevent ? true
+, withDBI ? true
 # use withExtraLibs to add additional dependencies of community modules
 , withExtraLibs ? [ ]
 , withOnlyInstalledCommunityModules ? [ ]
 , withCommunityModules ? [ ] }:
 
-assert withLibevent -> luaevent != null;
-assert withDBI -> luadbi != null;
 
 with stdenv.lib;
 
 let
-  libs        = [ luasocket luasec luaexpat luafilesystem luabitop ]
+  libs        = with lua5.pkgs; [ luazlib luasocket luasec luaexpat luafilesystem luabitop ]
                 ++ optional withLibevent luaevent
                 ++ optional withDBI luadbi
                 ++ withExtraLibs;
-  getPath     = lib : type : "${lib}/lib/lua/${lua5.luaversion}/?.${type};${lib}/share/lua/${lua5.luaversion}/?.${type}";
-  getLuaPath  = lib : getPath lib "lua";
-  getLuaCPath = lib : getPath lib "so";
-  luaPath     = concatStringsSep ";" (map getLuaPath  libs);
-  luaCPath    = concatStringsSep ";" (map getLuaCPath libs);
+  luaEnv = lua5.withPackages(ps: with ps; libs);
 in
 
 stdenv.mkDerivation rec {
@@ -39,26 +33,21 @@ stdenv.mkDerivation rec {
     sha256 = "0nfx3lngcy88nd81gb7v4kh3nz1bzsm67bxgpd2lprk54diqcrz1";
   };
 
-  buildInputs = [ lua5 makeWrapper libidn openssl ]
-    ++ optional withDBI luadbi;
+  buildInputs = [ makeWrapper libidn openssl ];
+  propagatedBuildInputs = [ luaEnv ];
 
   configureFlags = [
     "--ostype=linux"
     "--with-lua-include=${lua5}/include"
-    "--with-lua=${lua5}"
+    "--with-lua-bin=${luaEnv}/bin"
   ];
 
   postInstall = ''
       ${concatMapStringsSep "\n" (module: ''
         cp -r $communityModules/mod_${module} $out/lib/prosody/modules/
       '') (withCommunityModules ++ withOnlyInstalledCommunityModules)}
-      wrapProgram $out/bin/prosody \
-        --set LUA_PATH '${luaPath};' \
-        --set LUA_CPATH '${luaCPath};'
       wrapProgram $out/bin/prosodyctl \
-        --add-flags '--config "/etc/prosody/prosody.cfg.lua"' \
-        --set LUA_PATH '${luaPath};' \
-        --set LUA_CPATH '${luaCPath};'
+        --add-flags '--config "prosody.cfg.lua"'
     '';
 
   passthru.communityModules = withCommunityModules;
diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 609c782667e3..8db3038787cf 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -1,19 +1,14 @@
 { stdenv, darwin, fetchurl, makeWrapper, pkgconfig
-, harfbuzz, icu, lpeg, luaexpat, luazlib, luafilesystem, luasocket, luasec
-, fontconfig, lua, libiconv
+, harfbuzz, icu
+, lua
+, fontconfig, libiconv
 }:
 
 with stdenv.lib;
 
 let
 
-  libs          = [ lpeg luaexpat luazlib luafilesystem luasocket luasec ];
-  getPath       = lib : type : "${lib}/lib/lua/${lua.luaversion}/?.${type};${lib}/share/lua/${lua.luaversion}/?.${type}";
-  getLuaPath    = lib : getPath lib "lua";
-  getLuaCPath   = lib : getPath lib "so";
-  luaPath       = concatStringsSep ";" (map getLuaPath libs);
-  luaCPath      = concatStringsSep ";" (map getLuaCPath libs);
-
+  luaEnv = lua.withPackages(ps: with ps;[ lpeg luaexpat luazlib luafilesystem luasocket luasec]);
 in
 
 stdenv.mkDerivation rec {
@@ -26,8 +21,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [pkgconfig makeWrapper];
-  buildInputs = [ harfbuzz icu lua fontconfig libiconv ]
-  ++ libs
+  buildInputs = [ harfbuzz icu luaEnv fontconfig libiconv ]
   ++ optional stdenv.isDarwin darwin.apple_sdk.frameworks.AppKit
   ;
 
@@ -37,15 +31,6 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = optionalString stdenv.isDarwin "-framework AppKit";
 
-  LUA_PATH = luaPath;
-  LUA_CPATH = luaCPath;
-
-  postInstall = ''
-    wrapProgram $out/bin/sile \
-      --set LUA_PATH "${luaPath};" \
-      --set LUA_CPATH "${luaCPath};" \
-  '';
-
   # Hack to avoid TMPDIR in RPATHs.
   preFixup = ''rm -rf "$(pwd)" && mkdir "$(pwd)" '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fd86f6d4411..3ef020eca60c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5454,7 +5454,7 @@ in
   silc_server = callPackage ../servers/silc-server { };
 
   sile = callPackage ../tools/typesetting/sile {
-  inherit (lua52Packages) lua luaexpat luazlib luafilesystem lpeg luasocket luasec;
+    lua=lua5_2;
   };
 
   silver-searcher = callPackage ../tools/text/silver-searcher { };
@@ -7824,30 +7824,76 @@ in
 
   ### LUA MODULES
 
-  lua5_1 = callPackage ../development/interpreters/lua-5/5.1.nix { };
-  lua5_2 = callPackage ../development/interpreters/lua-5/5.2.nix { };
+  # don't add ./?.lua or if you do it change the checks
+  # else every folder is going to be added and generate
+  # "/bin/tar: Argument list too long'
+  getLuaPath = majorVersion: [
+     "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
+    "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
+  ];
+  getLuaCPath = majorVersion: [
+     "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
+  ];
+  lua5_1 = callPackage ../development/interpreters/lua-5/5.1.nix {
+    self = lua5_1;
+    inherit getLuaPath getLuaCPath;
+  };
+  lua5_2 = callPackage ../development/interpreters/lua-5/5.2.nix {
+    self = lua5_2;
+    inherit getLuaPath getLuaCPath;
+  };
   lua5_2_compat = callPackage ../development/interpreters/lua-5/5.2.nix {
     compat = true;
+    self = lua5_2;
+    inherit getLuaPath getLuaCPath;
+  };
+  lua5_3 = callPackage ../development/interpreters/lua-5/5.3.nix {
+    self = lua5_3;
+    inherit getLuaPath getLuaCPath;
   };
-  lua5_3 = callPackage ../development/interpreters/lua-5/5.3.nix { };
   lua5_3_compat = callPackage ../development/interpreters/lua-5/5.3.nix {
     compat = true;
+    self = lua5_3;
+    inherit getLuaPath getLuaCPath;
   };
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_1; });
-  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_2; });
-  lua53Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_3; });
-  luajitPackages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = luajit; });
+  lua51Packages = recurseIntoAttrs lua5_1.pkgs;
+  lua52Packages = recurseIntoAttrs lua5_2.pkgs;
+  lua53Packages = recurseIntoAttrs lua5_3.pkgs;
+  luajitPackages = recurseIntoAttrs luajit.pkgs;
 
   luaPackages = lua52Packages;
 
-  inherit (callPackages ../development/interpreters/luajit {})
-    luajit luajit_2_0 luajit_2_1;
+  # override instead ?
+  luajit_2_0 = callPackages ../development/interpreters/luajit {
+    self = luajit_2_0;
+    version = "2.0.5";
+    isStable = true;
+    sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
+    extraMeta = {
+      platforms = lib.filter (p: p != "aarch64-linux") meta.platforms;
+    };
+  };
+
+  luajit_2_1 = callPackages ../development/interpreters/luajit {
+    self = luajit_2_1;
+    version = "2.1.0-beta3";
+    isStable = false;
+    sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
+  };
+
+  luajit = luajit_2_1;
 
   luarocks = luaPackages.luarocks;
 
+  # fork that adds the 'convert2nix' command to luarocks
+  # hopefully it can be installed as an addon once luarocks
+  # completes addon support
+  luarocks-nix = luaPackages.luarocks-nix;
+
+
   toluapp = callPackage ../development/tools/toluapp {
     lua = lua5_1; # doesn't work with any other :(
   };
@@ -13549,8 +13595,7 @@ in
 
   prosody = callPackage ../servers/xmpp/prosody {
     # _compat can probably be removed on next minor version after 0.10.0
-    lua5 = lua5_2_compat;
-    inherit (lua52Packages) luasocket luasec luaexpat luafilesystem luabitop luaevent luadbi;
+    lua5 = lua5_1;
   };
 
   biboumi = callPackage ../servers/xmpp/biboumi { };
@@ -16161,7 +16206,7 @@ in
 
   awesome-4-0 = callPackage ../applications/window-managers/awesome {
     cairo = cairo.override { xcbSupport = true; };
-    luaPackages = luaPackages.override { inherit lua; };
+    lua=lua5_2_compat;
   };
   awesome = awesome-4-0;
 
@@ -19796,8 +19841,9 @@ in
 
   wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
 
+  # neovim needs either lua5.1 or 5.2 with the compatibility flags
   neovim-unwrapped = callPackage ../applications/editors/neovim {
-    luaPackages = luajitPackages;
+    lua=lua5_1;
   };
 
   neovim = wrapNeovim neovim-unwrapped { };
@@ -20547,7 +20593,10 @@ in
     tileMode = true;
   };
 
-  crawl = callPackage ../games/crawl { };
+  crawl = callPackage ../games/crawl {
+    # Still unstable with luajit
+    lua=lua5_1;
+  };
 
   crrcsim = callPackage ../games/crrcsim {};
 
@@ -20791,9 +20840,10 @@ in
 
   mrrescue = callPackage ../games/mrrescue { };
 
-  mudlet = libsForQt5.callPackage ../games/mudlet {
-    inherit (lua51Packages) luafilesystem lrexlib luazip luasqlite3;
-  };
+  # mudlet = libsForQt5.callPackage ../games/mudlet {
+  #   # inherit (lua51Packages) luafilesystem lrexlib luazip luasqlite3;
+  #   lua=lua5_1;
+  # };
 
   n2048 = callPackage ../games/n2048 {};
 
diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
new file mode 100644
index 000000000000..4a063a8e8a27
--- /dev/null
+++ b/pkgs/top-level/lua-generated-packages.nix
@@ -0,0 +1,812 @@
+/* pkgs/top-level/lua-generated-packages.nix is an auto-generated file -- DO NOT EDIT!
+Regenerate it with:
+nixpkgs$ maintainers/scripts/update-luarocks-packages.sh pkgs/top-level/lua-generated-packages.nix
+*/
+{
+self
+, lua
+, buildLuaPackage
+, stdenv
+, fetchurl
+, luaAtLeast
+, luaOlder
+, isLua51
+, isLua52
+, ...
+} @ args:
+with self;
+rec {
+lrexlib-posix = buildLuaPackage rec {
+  pname = "lrexlib-posix";
+  version = "2.9.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lrexlib-posix-2.9.0-1.src.rock;
+    sha256 = "0ifpybf4m94g1nk70l0f5m45gph0rbp5wrxrl1hnw8ibv3mc1b1r";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/rrthomas/lrexlib";
+    description="Regular expression library binding (POSIX flavour).";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luaevent = buildLuaPackage rec {
+  pname = "luaevent";
+  version = "0.4.4-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaevent-0.4.4-1.src.rock;
+    sha256 = "0yabg93m857mrnwyzxvpzx0jmlg8zdm0q1s3nmgrya1pmvzsz67g";
+  };
+  disabled = ( luaOlder "5.1") ;
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/harningt/luaevent";
+    description="libevent binding for Lua";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+coxpcall = buildLuaPackage rec {
+  pname = "coxpcall";
+  version = "1.17.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/manifests/hisham/coxpcall-1.17.0-1.src.rock;
+    sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://keplerproject.github.io/coxpcall";
+    description="Coroutine safe xpcall and pcall";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+std__debug = buildLuaPackage rec {
+  pname = "std._debug";
+  version = "1.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/std._debug-1.0-1.src.rock;
+    sha256 = "1b1y3xia06pk7i03l9kncy3iwxanl2hv05na4vfzhjz99l606i3m";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://lua-stdlib.github.io/_debug";
+    description="Debug Hints Library";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luv = buildLuaPackage rec {
+  pname = "luv";
+  version = "1.9.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luv-1.9.1-1.src.rock;
+    sha256 = "1b2gjzk7zixm98ah1xi02k1x2rhl109nqkn1w4jyjfwb3lrbhbfp";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="cmake";
+
+  meta = {
+    homepage = "https://github.com/luvit/luv";
+    description="Bare libuv bindings for lua";
+    license = {
+      fullName = "Apache 2.0";
+    };
+  };
+};
+nvim-client = buildLuaPackage rec {
+  pname = "nvim-client";
+  version = "0.0.1-26";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/nvim-client-0.0.1-26.src.rock;
+    sha256 = "1k3rrii6w2zjmwaanldsbm8fb2d5xzzfwzwjipikxsabivhrm9hs";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua mpack luv coxpcall   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/neovim/lua-client/archive/0.0.1-26.tar.gz";
+    description="Lua client to Nvim";
+    license = {
+      fullName = "Apache";
+    };
+  };
+};
+lrexlib-gnu = buildLuaPackage rec {
+  pname = "lrexlib-gnu";
+  version = "2.9.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lrexlib-gnu-2.9.0-1.src.rock;
+    sha256 = "036rda4rji1pbnbxk1nzjy5zmigdsiacqbzrbvciwq3lrxa2j5s2";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/rrthomas/lrexlib";
+    description="Regular expression library binding (GNU flavour).";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lpeg = buildLuaPackage rec {
+  pname = "lpeg";
+  version = "1.0.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock;
+    sha256 = "17ganb7sd4cd6l1zy00dr9717pcqngcn8wpafx7nki2m04gf76ql";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.inf.puc-rio.br/~roberto/lpeg.html";
+    description="Parsing Expression Grammars For Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luasystem = buildLuaPackage rec {
+  pname = "luasystem";
+  version = "0.2.1-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasystem-0.2.1-0.src.rock;
+    sha256 = "091xmp8cijgj0yzfsjrn7vljwznjnjn278ay7z9pjwpwiva0diyi";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/luasystem/";
+    description="Platform independent system calls for Lua.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+luadbi = buildLuaPackage rec {
+  pname = "luadbi";
+  version = "0.6-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luadbi-0.6-2.src.rock;
+    sha256 = "1hil1h5yi44avjsvmhmvmgma2yl6yvkagxxvsvgpsdmp8jvn6gvj";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mwild1/luadbi";
+    description="Database abstraction layer";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-iconv = buildLuaPackage rec {
+  pname = "lua-iconv";
+  version = "7-3";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-iconv-7-3.src.rock;
+    sha256 = "03xibhcqwihyjhxnzv367q4bfmzmffxl49lmjsq77g0prw8v0q83";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://ittner.github.com/lua-iconv/";
+    description="Lua binding to the iconv";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-cmsgpack = buildLuaPackage rec {
+  pname = "lua-cmsgpack";
+  version = "0.3-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-cmsgpack-0.3-2.src.rock;
+    sha256 = "062nk6y99d24qhahwp9ss4q2xhrx40djpl4vgbpmjs8wv0ds84di";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/antirez/lua-cmsgpack";
+    description="MessagePack C implementation and bindings for Lua 5.1";
+    license = {
+      fullName = "Two-clause BSD";
+    };
+  };
+};
+luaffi = buildLuaPackage rec {
+  pname = "luaffi";
+  version = "scm-1";
+
+  src = fetchurl {
+    url    = http://luarocks.org/dev/luaffi-scm-1.src.rock;
+    sha256 = "0dia66w8sgzw26bwy36gzyb2hyv7kh9n95lh5dl0158rqa6fsf26";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/facebook/luaffifb";
+    description="FFI library for calling C functions from lua";
+    license = {
+      fullName = "BSD";
+    };
+  };
+};
+std_normalize = buildLuaPackage rec {
+  pname = "std.normalize";
+  version = "2.0.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/std.normalize-2.0.2-1.src.rock;
+    sha256 = "0yn60zqnxflhhlv6xk6w0ifdfxk1qcg8gq1wnrrbwsxwpipsrfjh";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua std__debug   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://lua-stdlib.github.io/normalize";
+    description="Normalized Lua Functions";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-term = buildLuaPackage rec {
+  pname = "lua-term";
+  version = "0.3-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-term-0.3-1.src.rock;
+    sha256 = "1bxfaskb30hpcaz8jmv5mshp56dgxlc2bm6fgf02z556cdy3kapm";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/hoelzro/lua-term";
+    description="Terminal functions for Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua_cliargs = buildLuaPackage rec {
+  pname = "lua_cliargs";
+  version = "3.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua_cliargs-3.0-1.src.rock;
+    sha256 = "1m17pxirngpm5b1k71rqs8zlwwav1rv52z8d4w8kmj0xn4kvcrfi";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/amireh/lua_cliargs";
+    description="A command-line argument parser.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+say = buildLuaPackage rec {
+  pname = "say";
+  version = "1.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/say-1.2-1.src.rock;
+    sha256 = "0x367gyfzdv853ag2bbg5a2hsis4i9ryhb5brxp9gh136in5wjcw";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Lua String Hashing/Indexing Library";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+lpty = buildLuaPackage rec {
+  pname = "lpty";
+  version = "1.2.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lpty-1.2.2-1.src.rock;
+    sha256 = "1vxvsjgjfirl6ranz6k4q4y2dnxqh72bndbk400if22x8lqbkxzm";
+  };
+  disabled = ( luaOlder "5.1") ;
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="make";
+
+  meta = {
+    homepage = "http://www.tset.de/lpty/";
+    description="A simple facility for lua to control other programs via PTYs.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luaposix = buildLuaPackage rec {
+  pname = "luaposix";
+  version = "34.0.4-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaposix-34.0.4-1.src.rock;
+    sha256 = "0yrm5cn2iyd0zjd4liyj27srphvy0gjrjx572swar6zqr4dwjqp2";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [bit32 lua std_normalize   ];
+
+  buildType="command";
+
+  meta = {
+    homepage = "http://github.com/luaposix/luaposix/";
+    description="Lua bindings for POSIX";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-cjson = buildLuaPackage rec {
+  pname = "lua-cjson";
+  version = "2.1.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-cjson-2.1.0-1.src.rock;
+    sha256 = "0wmr0xr7qjj7gixfnja7nbkrn3jknmb4mzi9yxsa9lamqm4zhynv";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.kyne.com.au/~mark/software/lua-cjson.php";
+    description="A fast JSON encoding/parsing module";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+dkjson = buildLuaPackage rec {
+  pname = "dkjson";
+  version = "2.5-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/dkjson-2.5-2.src.rock;
+    sha256 = "1qy9bzqnb9pf9d48hik4iq8h68aw3270kmax7mmpvvpw7kkyp483";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://dkolf.de/src/dkjson-lua.fsl/";
+    description="David Kolf's JSON module for Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+busted = buildLuaPackage rec {
+  pname = "busted";
+  version = "2.0.rc12-1";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/busted-2.0.rc12-1.src.rock;
+    sha256 = "18fzdc7ww4nxwinnw9ah5hi329ghrf0h8xrwcy26lk9qcs9n079z";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Elegant Lua unit testing.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+mpack = buildLuaPackage rec {
+  pname = "mpack";
+  version = "1.0.7-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/mpack-1.0.7-0.src.rock;
+    sha256 = "0nq4ixaminkc7fwfpivysyv0al3j5dffsvgdrnwnqdg3w7jgfbw7";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/libmpack/libmpack-lua/releases/download/1.0.7/libmpack-lua-1.0.7.tar.gz";
+    description="Lua binding to libmpack";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luassert = buildLuaPackage rec {
+  pname = "luassert";
+  version = "1.7.10-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/luassert-1.7.10-0.src.rock;
+    sha256 = "03kd0zhpl2ir0r45z12bayvwahy8pbbcwk1vfphf0zx11ik84rss";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua say   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Lua Assertions Extension";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+ltermbox = buildLuaPackage rec {
+  pname = "ltermbox";
+  version = "0.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/ltermbox-0.2-1.src.rock;
+    sha256 = "08jqlmmskbi1ml1i34dlmg6hxcs60nlm32dahpxhcrgjnfihmyn8";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://code.google.com/p/termbox";
+    description="A termbox library package";
+    license = {
+      fullName = "New BSD License";
+    };
+  };
+};
+luafilesystem = buildLuaPackage rec {
+  pname = "luafilesystem";
+  version = "1.7.0-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luafilesystem-1.7.0-2.src.rock;
+    sha256 = "0xhmd08zklsgpnpjr9rjipah35fbs8jd4v4va36xd8bpwlvx9rk5";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "git://github.com/keplerproject/luafilesystem";
+    description="File System Library for the Lua Programming Language";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luaexpat = buildLuaPackage rec {
+  pname = "luaexpat";
+  version = "1.3.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
+    sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.keplerproject.org/luaexpat/";
+    description="XML Expat parsing";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+mediator_lua = buildLuaPackage rec {
+  pname = "mediator_lua";
+  version = "1.1.2-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/mediator_lua-1.1.2-0.src.rock;
+    sha256 = "18j49vvs94yfk4fw0xsq4v3j4difr6c99gfba0kxairmcqamd1if";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/mediator_lua/";
+    description="Event handling through channels";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+luacheck = buildLuaPackage rec {
+  pname = "luacheck";
+  version = "0.21.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luacheck-0.21.2-1.src.rock;
+    sha256 = "0lwr8fz40k25psir08m9il82f4slciw42j337h285qqh2szv7sf9";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua luafilesystem   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mpeterv/luacheck";
+    description="A static analyzer and a linter for Lua";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+lua-zlib = buildLuaPackage rec {
+  pname = "lua-zlib";
+  version = "1.2-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-zlib-1.2-0.src.rock;
+    sha256 = "0qa0vnx45nxdj6fqag6fr627zsnd2bmrr9bdbm8jv6lcnyi6nhs2";
+  };
+  disabled = ( luaOlder "5.1") ;
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/brimworks/lua-zlib";
+    description="Simple streaming interface to zlib for Lua.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+ansicolors = buildLuaPackage rec {
+  pname = "ansicolors";
+  version = "1.0.2-3";
+
+  src = fetchurl {
+    url    = https://luarocks.org/ansicolors-1.0.2-3.src.rock;
+    sha256 = "1mhmr090y5394x1j8p44ws17sdwixn5a0r4i052bkfgk3982cqfz";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/kikito/ansicolors.lua";
+    description="Library for color Manipulation.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+penlight = buildLuaPackage rec {
+  pname = "penlight";
+  version = "1.3.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/penlight-1.3.1-1.src.rock;
+    sha256 = "10w7yf1n3nrr5ima9aggs9zd7mwiynb29df4vl2qb6ca0p2zrihk";
+  };
+
+
+  propagatedBuildInputs = [luafilesystem   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://stevedonovan.github.com/Penlight";
+    description="Lua utility libraries loosely based on the Python standard libraries";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luuid = buildLuaPackage rec {
+  pname = "luuid";
+  version = "20120509-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luuid-20120509-2.src.rock;
+    sha256 = "08q54x0m51w89np3n117h2a153wsgv3qayabd8cz6i55qm544hkg";
+  };
+  disabled = ( luaOlder "5.2") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/#luuid";
+    description="A library for UUID generation";
+    license = {
+      fullName = "Public domain";
+    };
+  };
+};
+luazip = buildLuaPackage rec {
+  pname = "luazip";
+  version = "1.2.7-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luazip-1.2.7-1.src.rock;
+    sha256 = "1yprlr1ap6bhshhy88qfphmmyg9zp1py2hj2158iw6vsva0fk03l";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mpeterv/luazip";
+    description="Library for reading files inside zip files";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luasec = buildLuaPackage rec {
+  pname = "luasec";
+  version = "0.7alpha-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasec-0.7alpha-2.src.rock;
+    sha256 = "1292mlmxcp6i205081n512b4c6zsbjxrjfjjlfmn0spqfdc64m51";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua luasocket   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/brunoos/luasec/wiki";
+    description="A binding for OpenSSL library to provide TLS/SSL communication over LuaSocket.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luasocket = buildLuaPackage rec {
+  pname = "luasocket";
+  version = "3.0rc1-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasocket-3.0rc1-2.src.rock;
+    sha256 = "1isin9m40ixpqng6ds47skwa4zxrc6w8blza8gmmq566w6hz50iq";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://luaforge.net/projects/luasocket/";
+    description="Network support for the Lua language";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+}
+/* GENERATED */
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index ec2ced52eb4c..1e2b2f7e7790 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -10,13 +10,44 @@
 , glib, gobject-introspection, libevent, zlib, autoreconfHook, gnum4
 , mysql, postgresql, cyrus_sasl
 , fetchFromGitHub, libmpack, which, fetchpatch, writeText
+, pkgs
+, fetchgit
+, overrides ? (self: super: {})
+, lib
+, libiconv
 }:
 
 let
-  isLua52 = lua.luaversion == "5.2";
+  packages = ( self:
+
+let
+  luaAtLeast = lib.versionAtLeast lua.luaversion;
+  luaOlder = lib.versionOlder lua.luaversion;
+  isLua51 = (lib.versions.majorMinor lua.version) == "5.1";
+  isLua52 = (lib.versions.majorMinor lua.version) == "5.2";
   isLua53 = lua.luaversion == "5.3";
   isLuaJIT = (builtins.parseDrvName lua.name).name == "luajit";
 
+  # Check whether a derivation provides a lua module.
+  hasLuaModule = drv: drv? luaModule ;
+
+  callPackage = pkgs.newScope self;
+
+  requiredLuaModules = drvs: with stdenv.lib; let
+    modules =  filter hasLuaModule drvs;
+  in unique ([lua] ++ modules ++ concatLists (catAttrs "requiredLuaModules" modules));
+
+  # Convert derivation to a lua module.
+  toLuaModule = drv:
+    drv.overrideAttrs( oldAttrs: {
+      # Use passthru in order to prevent rebuilds when possible.
+      passthru = (oldAttrs.passthru or {})// {
+        luaModule = lua;
+        requiredLuaModules = requiredLuaModules drv.propagatedBuildInputs;
+      };
+    });
+
+
   platformString =
     if stdenv.isDarwin then "macosx"
     else if stdenv.isFreeBSD then "freebsd"
@@ -24,21 +55,55 @@ let
     else if stdenv.isSunOS then "solaris"
     else throw "unsupported platform";
 
-  self = _self;
-  _self = with self; {
-  inherit lua;
-  inherit (stdenv.lib) maintainers;
-
-  # helper functions for dealing with LUA_PATH and LUA_CPATH
-  getPath       = lib : type : "${lib}/lib/lua/${lua.luaversion}/?.${type};${lib}/share/lua/${lua.luaversion}/?.${type}";
-  getLuaPath    = lib : getPath lib "lua";
-  getLuaCPath   = lib : getPath lib "so";
 
   #define build lua package function
   buildLuaPackage = callPackage ../development/lua-modules/generic {
     inherit lua writeText;
   };
 
+  buildLuaApplication = args: buildLuarocksPackage ({namePrefix="";} // args );
+
+  buildLuarocksPackage = with pkgs.lib; makeOverridable( callPackage ../development/interpreters/lua-5/build-lua-package.nix {
+    inherit toLuaModule;
+    inherit lua writeText;
+  });
+  # TODO move that as python/haskell does
+  # generatedPackages = lib.optionalAttrs (builtins.pathExists path) (import path {
+  #     inherit self stdenv fetchurl requiredLuaModules luaOlder luaAtLeast
+  #     isLua51 isLua52 isLuaJIT buildLuaPackage lua;
+  # });
+
+  # TODO add list of derivations
+  getLuaPaths = majorVersion: [
+     "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
+    "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
+  ];
+  getLuaCPaths = majorVersion: [
+     "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
+  ];
+
+
+
+  # # makeSearchPath = subDir: packages:
+  # #   concatStringsSep ":" (map (path: path + "/" + subDir) (builtins.filter (x: x != null) packages));
+  # makeLuaPath =
+  # makeLuaCPath
+  # makeLuaPath = drvs: stdenv.lib.makeSearchPath python.sitePackages (requiredLuaModules drvs);
+  # makeLuaCPath = drvs: stdenv.lib.makeSearchPath python.sitePackages (requiredLuaModules drvs);
+
+  # inspired by makePythonPath
+  # makeLuaPath = :
+in
+with self; {
+
+    inherit toLuaModule;
+    inherit requiredLuaModules luaOlder luaAtLeast
+      isLua51 isLua52 isLuaJIT buildLuaPackage lua callPackage;
+
+  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {
+    inherit lua; inherit (pkgs) makeSetupHook makeWrapper;
+  };
+
   luarocks = callPackage ../development/tools/misc/luarocks {
     inherit lua;
   };
