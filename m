From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] PR comments
Date: Sat, 12 Sep 2015 21:58:35 +0000
Message-ID: <9834.patch.68e802c46b0a@nixpkgs.nixlore.dev>
In-Reply-To: <9834@nixpkgs.nixlore.dev>
References: <9834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9834/commits/68e802c46b0af8e648ffbcda853a8134ce765e23
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix | 246 +++++++++---------
 pkgs/top-level/all-packages.nix               |   2 +-
 2 files changed, 124 insertions(+), 124 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index e4065a2bfe0e..89e0016f98de 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -10,130 +10,130 @@ let
   patchSet = import ./rvm-patchsets.nix { inherit fetchFromGitHub; };
   config = import ./config.nix { inherit fetchFromSavannah; };
 
-generic = { majorVersion, minorVersion, teenyVersion, patchLevel, sha256 }: let
-  versionNoPatch = "${majorVersion}.${minorVersion}.${teenyVersion}";
-  version = "${versionNoPatch}-p${patchLevel}";
-  fullVersionName = if patchLevel != "0" && stdenv.lib.versionOlder versionNoPatch "2.1"
-    then version
-    else versionNoPatch;
-  tag = "v" + stdenv.lib.replaceChars ["." "p" "-"] ["_" "_" ""] fullVersionName;
-  isRuby21 = majorVersion == "2" && minorVersion == "1";
-  isRuby18 = majorVersion == "1" && minorVersion == "8";
-  baseruby = self.override { useRailsExpress = false; };
-  self = lib.makeOverridable (
-    { stdenv, lib, fetchurl, fetchFromSavannah, fetchFromGitHub
-    , useRailsExpress ? true
-    , zlib, zlibSupport ? true
-    , openssl, opensslSupport ? true
-    , gdbm, gdbmSupport ? true
-    , ncurses, readline, cursesSupport ? true
-    , groff, docSupport ? false
-    , libyaml, yamlSupport ? true
-    , libffi, fiddleSupport ? true
-    , autoreconfHook, bison, autoconf
-    , darwin ? null
-    }:
-    stdenv.mkDerivation rec {
-      inherit version;
-
-      name = "ruby-${version}";
-
-      src = if useRailsExpress then fetchFromGitHub {
-        owner  = "ruby";
-        repo   = "ruby";
-        rev    = tag;
-        sha256 = sha256.git;
-      } else fetchurl {
-        url = "http://cache.ruby-lang.org/pub/ruby/${majorVersion}.${minorVersion}/ruby-${fullVersionName}.tar.gz";
-        sha256 = sha256.src;
-      };
-
-      # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
-      NROFF = "${groff}/bin/nroff";
-
-      buildInputs = ops useRailsExpress [ autoreconfHook bison ]
-        ++ (op fiddleSupport libffi)
-        ++ (ops cursesSupport [ ncurses readline ])
-        ++ (op docSupport groff)
-        ++ (op zlibSupport zlib)
-        ++ (op opensslSupport openssl)
-        ++ (op gdbmSupport gdbm)
-        ++ (op yamlSupport libyaml)
-        # Looks like ruby fails to build on darwin without readline even if curses
-        # support is not enabled, so add readline to the build inputs if curses
-        # support is disabled (if it's enabled, we already have it) and we're
-        # running on darwin
-        ++ (op (!cursesSupport && stdenv.isDarwin) readline)
-        ++ (ops stdenv.isDarwin (with darwin; [ libiconv libobjc libunwind ]))
-        ++ op isRuby18 autoconf;
-
-      enableParallelBuilding = true;
-
-      patches = (import ./patchsets.nix {
-        inherit patchSet useRailsExpress ops patchLevel;
-      })."${versionNoPatch}";
-
-      postUnpack = opString isRuby21 ''
-        rm "$sourceRoot/enc/unicode/name2ctype.h"
-      '';
-
-      postPatch = opString (!isRuby18) (if isRuby21 then ''
-        rm tool/config_files.rb
-        cp ${config}/config.guess tool/
-        cp ${config}/config.sub tool/
-      '' else opString useRailsExpress ''
-        sed -i configure.in -e '/config.guess/d'
-        cp ${config}/config.guess tool/
-        cp ${config}/config.sub tool/
-      '');
-
-      configureFlags = ["--enable-shared" "--enable-pthread"]
-        ++ op useRailsExpress "--with-baseruby=${baseruby}/bin/ruby"
-        ++ ops stdenv.isDarwin [
-          # on darwin, we have /usr/include/tk.h -- so the configure script detects
-          # that tk is installed
-          "--with-out-ext=tk"
-          # on yosemite, "generating encdb.h" will hang for a very long time without this flag
-          "--with-setjmp-type=setjmp"
-        ];
-
-      installFlags = stdenv.lib.optionalString docSupport "install-doc";
-      # Bundler tries to create this directory
-      postInstall = ''
+  generic = { majorVersion, minorVersion, teenyVersion, patchLevel, sha256 }: let
+    versionNoPatch = "${majorVersion}.${minorVersion}.${teenyVersion}";
+    version = "${versionNoPatch}-p${patchLevel}";
+    fullVersionName = if patchLevel != "0" && stdenv.lib.versionOlder versionNoPatch "2.1"
+      then version
+      else versionNoPatch;
+    tag = "v" + stdenv.lib.replaceChars ["." "p" "-"] ["_" "_" ""] fullVersionName;
+    isRuby21 = majorVersion == "2" && minorVersion == "1";
+    isRuby18 = majorVersion == "1" && minorVersion == "8";
+    baseruby = self.override { useRailsExpress = false; };
+    self = lib.makeOverridable (
+      { stdenv, lib, fetchurl, fetchFromSavannah, fetchFromGitHub
+      , useRailsExpress ? true
+      , zlib, zlibSupport ? true
+      , openssl, opensslSupport ? true
+      , gdbm, gdbmSupport ? true
+      , ncurses, readline, cursesSupport ? true
+      , groff, docSupport ? false
+      , libyaml, yamlSupport ? true
+      , libffi, fiddleSupport ? true
+      , autoreconfHook, bison, autoconf
+      , darwin ? null
+      }:
+      stdenv.mkDerivation rec {
+        inherit version;
+
+        name = "ruby-${version}";
+
+        src = if useRailsExpress then fetchFromGitHub {
+          owner  = "ruby";
+          repo   = "ruby";
+          rev    = tag;
+          sha256 = sha256.git;
+        } else fetchurl {
+          url = "http://cache.ruby-lang.org/pub/ruby/${majorVersion}.${minorVersion}/ruby-${fullVersionName}.tar.gz";
+          sha256 = sha256.src;
+        };
+
+        # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
+        NROFF = "${groff}/bin/nroff";
+
+        buildInputs = ops useRailsExpress [ autoreconfHook bison ]
+          ++ (op fiddleSupport libffi)
+          ++ (ops cursesSupport [ ncurses readline ])
+          ++ (op docSupport groff)
+          ++ (op zlibSupport zlib)
+          ++ (op opensslSupport openssl)
+          ++ (op gdbmSupport gdbm)
+          ++ (op yamlSupport libyaml)
+          # Looks like ruby fails to build on darwin without readline even if curses
+          # support is not enabled, so add readline to the build inputs if curses
+          # support is disabled (if it's enabled, we already have it) and we're
+          # running on darwin
+          ++ (op (!cursesSupport && stdenv.isDarwin) readline)
+          ++ (ops stdenv.isDarwin (with darwin; [ libiconv libobjc libunwind ]))
+          ++ op isRuby18 autoconf;
+
+        enableParallelBuilding = true;
+
+        patches = (import ./patchsets.nix {
+          inherit patchSet useRailsExpress ops patchLevel;
+        })."${versionNoPatch}";
+
+        postUnpack = opString isRuby21 ''
+          rm "$sourceRoot/enc/unicode/name2ctype.h"
+        '';
+
+        postPatch = opString (!isRuby18) (if isRuby21 then ''
+          rm tool/config_files.rb
+          cp ${config}/config.guess tool/
+          cp ${config}/config.sub tool/
+        '' else opString useRailsExpress ''
+          sed -i configure.in -e '/config.guess/d'
+          cp ${config}/config.guess tool/
+          cp ${config}/config.sub tool/
+        '');
+
+        configureFlags = ["--enable-shared" "--enable-pthread"]
+          ++ op useRailsExpress "--with-baseruby=${baseruby}/bin/ruby"
+          ++ ops stdenv.isDarwin [
+            # on darwin, we have /usr/include/tk.h -- so the configure script detects
+            # that tk is installed
+            "--with-out-ext=tk"
+            # on yosemite, "generating encdb.h" will hang for a very long time without this flag
+            "--with-setjmp-type=setjmp"
+          ];
+
+        installFlags = stdenv.lib.optionalString docSupport "install-doc";
         # Bundler tries to create this directory
-        mkdir -pv $out/${passthru.gemPath}
-        mkdir -p $out/nix-support
-        cat > $out/nix-support/setup-hook <<EOF
-        addGemPath() {
-          addToSearchPath GEM_PATH \$1/${passthru.gemPath}
-        }
-
-        envHooks+=(addGemPath)
-        EOF
-      '' + opString useRailsExpress ''
-        rbConfig=$(find $out/lib/ruby -name rbconfig.rb)
-
-        # Prevent the baseruby from being included in the closure.
-        sed -i '/^  CONFIG\["BASERUBY"\]/d' $rbConfig
-        sed -i "s|'--with-baseruby=${baseruby}/bin/ruby'||" $rbConfig
-      '';
-
-      meta = {
-        license = stdenv.lib.licenses.ruby;
-        homepage = "http://www.ruby-lang.org/en/";
-        description = "The Ruby language";
-        platforms = stdenv.lib.platforms.all;
-      };
-
-      passthru = rec {
-        inherit majorVersion minorVersion teenyVersion patchLevel;
-        rubyEngine = "ruby";
-        baseRuby = baseruby;
-        libPath = "lib/${versionNoPatch}";
-        gemPath = "lib/${rubyEngine}/gems/${versionNoPatch}";
-      };
-    }
-  ) args; in self;
+        postInstall = ''
+          # Bundler tries to create this directory
+          mkdir -pv $out/${passthru.gemPath}
+          mkdir -p $out/nix-support
+          cat > $out/nix-support/setup-hook <<EOF
+          addGemPath() {
+            addToSearchPath GEM_PATH \$1/${passthru.gemPath}
+          }
+
+          envHooks+=(addGemPath)
+          EOF
+        '' + opString useRailsExpress ''
+          rbConfig=$(find $out/lib/ruby -name rbconfig.rb)
+
+          # Prevent the baseruby from being included in the closure.
+          sed -i '/^  CONFIG\["BASERUBY"\]/d' $rbConfig
+          sed -i "s|'--with-baseruby=${baseruby}/bin/ruby'||" $rbConfig
+        '';
+
+        meta = {
+          license = stdenv.lib.licenses.ruby;
+          homepage = "http://www.ruby-lang.org/en/";
+          description = "The Ruby language";
+          platforms = stdenv.lib.platforms.all;
+        };
+
+        passthru = rec {
+          inherit majorVersion minorVersion teenyVersion patchLevel;
+          rubyEngine = "ruby";
+          baseRuby = baseruby;
+          libPath = "lib/${versionNoPatch}";
+          gemPath = "lib/${rubyEngine}/gems/${versionNoPatch}";
+        };
+      }
+    ) args; in self;
 
 in {
   ruby_1_8_7 = generic {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58185dee3cf2..3b781fc768a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5088,7 +5088,7 @@ let
   bundlerEnv = callPackage ../development/interpreters/ruby/bundler-env { };
 
   ruby_1_8_7 = callPackage ../development/interpreters/ruby/ruby-1.8.7.nix { };
-  inherit (callPackage ../development/interpreters/ruby {})
+  inherit (callPackages ../development/interpreters/ruby {})
     # TODO: uncomment when ruby_1_8_7 doesn't need autoconf
     # ruby_1_8_7
     ruby_1_9_3
