From: "John Ericson" <jericson@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] top-level: Big sed to fix fallout of reorg
Date: Fri, 16 Dec 2016 15:44:51 +0000
Message-ID: <21209.patch.c33c3cc8b59f@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209/commits/c33c3cc8b59fbe10685c9813f32d376c790d5845
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command that did this was:
(cd pkgs/indices; find -type f) | grep -v 'default\.nix' | cut -d/ -f2 | xargs -n1 -I % bash -c "git ls-files | xargs sed -i -e 's_top-level/%_indices/%_g'"
---
 .mention-bot                                  |  4 +-
 asdf.nix                                      |  1 +
 doc/coding-conventions.xml                    |  2 +-
 doc/languages-frameworks/lua.xml              |  2 +-
 doc/languages-frameworks/perl.xml             |  4 +-
 doc/languages-frameworks/python.md            | 16 ++---
 doc/quick-start.xml                           |  6 +-
 doc/release-notes.xml                         |  2 +-
 doc/submitting-changes.xml                    |  2 +-
 .../audio/groovebasin/default.nix             |  2 +-
 pkgs/applications/editors/zed/default.nix     |  2 +-
 .../irc/quassel-webserver/default.nix         |  2 +-
 .../networking/irc/shout/default.nix          |  2 +-
 pkgs/development/compilers/ghcjs/base.nix     |  2 +-
 pkgs/development/compilers/uhc/default.nix    |  2 +-
 .../python/cpython/2.6/default.nix            |  2 +-
 .../python/cpython/2.7/default.nix            |  2 +-
 .../python/cpython/3.3/default.nix            |  2 +-
 .../python/cpython/3.4/default.nix            |  2 +-
 .../python/cpython/3.5/default.nix            |  2 +-
 .../python/cpython/3.6/default.nix            |  2 +-
 .../interpreters/python/pypy/2.7/default.nix  |  2 +-
 pkgs/development/interpreters/python/wrap.sh  |  2 +-
 .../libraries/qt-5/5.6/default.nix            |  2 +-
 .../libraries/qt-5/5.7/default.nix            |  2 +-
 .../development/libraries/subunit/default.nix |  2 +-
 pkgs/tools/networking/airfield/default.nix    |  2 +-
 pkgs/tools/networking/statsd/default.nix      |  2 +-
 test.nix                                      | 58 +++++++++++++++++++
 29 files changed, 97 insertions(+), 38 deletions(-)
 create mode 100644 asdf.nix
 create mode 100644 test.nix

diff --git a/.mention-bot b/.mention-bot
index d8529bd9123e..d4e20f44807b 100644
--- a/.mention-bot
+++ b/.mention-bot
@@ -5,9 +5,9 @@
     "shlevy"
   ],
   "alwaysNotifyForPaths": [
-    { "name": "FRidh", "files": ["pkgs/top-level/python-packages.nix", "pkgs/development/interpreters/python/*", "pkgs/development/python-modules/*" ] },
+    { "name": "FRidh", "files": ["pkgs/indices/python-packages.nix", "pkgs/development/interpreters/python/*", "pkgs/development/python-modules/*" ] },
     { "name": "LnL7", "files": ["pkgs/stdenv/darwin/*", "pkgs/os-specific/darwin/*"] },
     { "name": "copumpkin", "files": ["pkgs/stdenv/darwin/*", "pkgs/os-specific/darwin/apple-source-releases/*"] }
   ],
-  "fileBlacklist": ["pkgs/top-level/all-packages.nix"]
+  "fileBlacklist": ["pkgs/indices/all-packages.nix"]
 }
diff --git a/asdf.nix b/asdf.nix
new file mode 100644
index 000000000000..0967ef424bce
--- /dev/null
+++ b/asdf.nix
@@ -0,0 +1 @@
+{}
diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
index 4348dc8bf720..7acdcdf54a22 100644
--- a/doc/coding-conventions.xml
+++ b/doc/coding-conventions.xml
@@ -615,7 +615,7 @@ evaluate correctly.</para>
   </para>
   <para>You can find many source fetch helpers in <literal>pkgs/build-support/fetch*</literal>.
   </para>
-  <para>In the file <literal>pkgs/top-level/all-packages.nix</literal> you can
+  <para>In the file <literal>pkgs/indices/all-packages.nix</literal> you can
     find fetch helpers, these have names on the form
     <literal>fetchFrom*</literal>. The intention of these are to provide
     snapshot fetches but using the same api as some of the version controlled
diff --git a/doc/languages-frameworks/lua.xml b/doc/languages-frameworks/lua.xml
index 39b086af4cb1..1b61afd84f3c 100644
--- a/doc/languages-frameworks/lua.xml
+++ b/doc/languages-frameworks/lua.xml
@@ -15,7 +15,7 @@
 
 <para>
   Lua packages are defined
-  in <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/lua-packages.nix"><filename>pkgs/top-level/lua-packages.nix</filename></link>.
+  in <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/indices/lua-packages.nix"><filename>pkgs/indices/lua-packages.nix</filename></link>.
   Most of them are simple. For example:
 
   <programlisting>
diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
index dfb463b99912..1b1c3d557242 100644
--- a/doc/languages-frameworks/perl.xml
+++ b/doc/languages-frameworks/perl.xml
@@ -10,7 +10,7 @@ standard <varname>Makefile.PL</varname>.  It’s implemented in <link
 xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic"><filename>pkgs/development/perl-modules/generic</filename></link>.</para>
 
 <para>Perl packages from CPAN are defined in <link
-xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix"><filename>pkgs/top-level/perl-packages.nix</filename></link>,
+xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/indices/perl-packages.nix"><filename>pkgs/indices/perl-packages.nix</filename></link>,
 rather than <filename>pkgs/all-packages.nix</filename>.  Most Perl
 packages are so straight-forward to build that they are defined here
 directly, rather than having a separate function for each package
@@ -172,7 +172,7 @@ $ nix-generate-from-cpan XML::Simple
 </screen>
 
 The output can be pasted into
-<filename>pkgs/top-level/perl-packages.nix</filename> or wherever else
+<filename>pkgs/indices/perl-packages.nix</filename> or wherever else
 you need it.</para>
 
 </section>
diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
index e7a8b034a112..1bf04420d06e 100644
--- a/doc/languages-frameworks/python.md
+++ b/doc/languages-frameworks/python.md
@@ -98,7 +98,7 @@ We will first have a look at how Python packages are packaged on Nix. Then, we w
 #### Python packaging on Nix
 
 On Nix all packages are built by functions. The main function in Nix for building Python packages is [`buildPythonPackage`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/default.nix).
-Let's see how we would build the `toolz` package. According to [`python-packages.nix`](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/top-level/python-packages.nix) `toolz` is build using
+Let's see how we would build the `toolz` package. According to [`python-packages.nix`](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/indices/python-packages.nix) `toolz` is build using
 
 ```nix
 toolz = buildPythonPackage rec{
@@ -132,7 +132,7 @@ The output of the function is a derivation, which is an attribute with the name
 so `python27Packages`, `python34Packages`, `python35Packages` and `pypyPackages`.
 
 The above example works when you're directly working on
-`pkgs/top-level/python-packages.nix` in the Nixpkgs repository. Often though,
+`pkgs/indices/python-packages.nix` in the Nixpkgs repository. Often though,
 you will want to test a Nix expression outside of the Nixpkgs tree. If you
 create a `shell.nix` file with the following contents
 
@@ -442,15 +442,15 @@ Python libraries and applications that use `setuptools` or
 `distutils` are typically build with respectively the `buildPythonPackage` and
 `buildPythonApplication` functions. These two functions also support installing a `wheel`.
 
-All Python packages reside in `pkgs/top-level/python-packages.nix` and all
+All Python packages reside in `pkgs/indices/python-packages.nix` and all
 applications elsewhere. In case a package is used as both a library and an application,
-then the package should be in `pkgs/top-level/python-packages.nix` since only those packages are made
+then the package should be in `pkgs/indices/python-packages.nix` since only those packages are made
 available for all interpreter versions. The preferred location for library expressions is in
 `pkgs/development/python-modules`. It is important that these packages are
-called from `pkgs/top-level/python-packages.nix` and not elsewhere, to guarantee
+called from `pkgs/indices/python-packages.nix` and not elsewhere, to guarantee
 the right version of the package is built.
 
-Based on the packages defined in `pkgs/top-level/python-packages.nix` an
+Based on the packages defined in `pkgs/indices/python-packages.nix` an
 attribute set is created for each available Python interpreter. The available
 sets are
 
@@ -516,7 +516,7 @@ as the interpreter unless overriden otherwise.
 All parameters from `mkDerivation` function are still supported.
 
 * `namePrefix`: Prepended text to `${name}` parameter. Defaults to `"python3.3-"` for Python 3.3, etc. Set it to `""` if you're packaging an application or a command line tool.
-* `disabled`: If `true`, package is not build for particular python interpreter version. Grep around `pkgs/top-level/python-packages.nix` for examples.
+* `disabled`: If `true`, package is not build for particular python interpreter version. Grep around `pkgs/indices/python-packages.nix` for examples.
 * `setupPyBuildFlags`: List of flags passed to `setup.py build_ext` command.
 * `pythonPath`: List of packages to be added into `$PYTHONPATH`. Packages in `pythonPath` are not propagated (contrary to `propagatedBuildInputs`).
 * `preShellHook`: Hook to execute commands before `shellHook`.
@@ -812,5 +812,5 @@ Following rules are desired to be respected:
 
 * Make sure package builds for all python interpreters. Use `disabled` argument to `buildPythonPackage` to set unsupported interpreters.
 * If tests need to be disabled for a package, make sure you leave a comment about reasoning.
-* Packages in `pkgs/top-level/python-packages.nix` are sorted quasi-alphabetically to avoid merge conflicts.
+* Packages in `pkgs/indices/python-packages.nix` are sorted quasi-alphabetically to avoid merge conflicts.
 * Python libraries are supposed to be in `python-packages.nix` and packaged with `buildPythonPackage`. Python applications live outside of `python-packages.nix` and are packaged with `buildPythonApplication`.
diff --git a/doc/quick-start.xml b/doc/quick-start.xml
index 5ed959abacec..5dc168cf9f0d 100644
--- a/doc/quick-start.xml
+++ b/doc/quick-start.xml
@@ -109,7 +109,7 @@ $ git add pkgs/development/libraries/libfoo/default.nix</screen>
 
         <listitem>
           <para>XML::Simple, a Perl module: <link
-          xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix"><filename>pkgs/top-level/perl-packages.nix</filename></link>
+          xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/indices/perl-packages.nix"><filename>pkgs/indices/perl-packages.nix</filename></link>
           (search for the <varname>XMLSimple</varname> attribute).
           Most Perl modules are so simple to build that they are
           defined directly in <filename>perl-packages.nix</filename>;
@@ -171,12 +171,12 @@ $ git add pkgs/development/libraries/libfoo/default.nix</screen>
   <listitem>
     <para>Add a call to the function defined in the previous step to
     <link
-    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix"><filename>pkgs/top-level/all-packages.nix</filename></link>
+    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/indices/all-packages.nix"><filename>pkgs/indices/all-packages.nix</filename></link>
     with some descriptive name for the variable,
     e.g. <varname>libfoo</varname>.
 
     <screen>
-$ emacs pkgs/top-level/all-packages.nix</screen>
+$ emacs pkgs/indices/all-packages.nix</screen>
       
     </para>
 
diff --git a/doc/release-notes.xml b/doc/release-notes.xml
index a50ee877acdd..8f1afbc362d6 100644
--- a/doc/release-notes.xml
+++ b/doc/release-notes.xml
@@ -346,7 +346,7 @@ xlink:href='http://nixos.org/releases/nix/nix-0.10/'>Nix
 
   <listitem><para><filename>pkgs/system/all-packages-generic.nix</filename>
   is gone, we now just have
-  <filename>pkgs/top-level/all-packages.nix</filename> that contains
+  <filename>pkgs/indices/all-packages.nix</filename> that contains
   all available packages.  This should cause much less confusion with
   users.  <filename>all-packages.nix</filename> is a function that by
   default returns packages for the current platform, but you can
diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index 0b09dffbb2d3..84a2f8664e56 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -125,7 +125,7 @@ Additional information.
 
 <itemizedlist>
 <listitem>
-<para>Make sure it's in <command>pkgs/top-level/all-packages.nix</command>
+<para>Make sure it's in <command>pkgs/indices/all-packages.nix</command>
 </para>
 </listitem>
 
diff --git a/pkgs/applications/audio/groovebasin/default.nix b/pkgs/applications/audio/groovebasin/default.nix
index 7eb2e85f7bed..b42bb4286654 100644
--- a/pkgs/applications/audio/groovebasin/default.nix
+++ b/pkgs/applications/audio/groovebasin/default.nix
@@ -3,7 +3,7 @@
 with stdenv.lib;
 
 let
-  nodePackages = callPackage (import ../../../top-level/node-packages.nix) {
+  nodePackages = callPackage (import ../../../indices/node-packages.nix) {
     inherit nodejs;
     neededNatives = [ libgroove python utillinux ];
     self = nodePackages;
diff --git a/pkgs/applications/editors/zed/default.nix b/pkgs/applications/editors/zed/default.nix
index 0170319871f0..062938ce101b 100644
--- a/pkgs/applications/editors/zed/default.nix
+++ b/pkgs/applications/editors/zed/default.nix
@@ -9,7 +9,7 @@ let
   #   fetch package.json from Zed's repository
   #   run `npm2nix package.json node.nix`
   #   and replace node.nix with new one
-  nodePackages = import ../../../../pkgs/top-level/node-packages.nix {
+  nodePackages = import ../../../../pkgs/indices/node-packages.nix {
     inherit pkgs;
     inherit (pkgs) stdenv nodejs fetchurl fetchgit;
     neededNatives = [ pkgs.python ] ++ pkgs.lib.optional pkgs.stdenv.isLinux pkgs.utillinux;
diff --git a/pkgs/applications/networking/irc/quassel-webserver/default.nix b/pkgs/applications/networking/irc/quassel-webserver/default.nix
index 4ca3d619aa69..dbdd0abe92d4 100644
--- a/pkgs/applications/networking/irc/quassel-webserver/default.nix
+++ b/pkgs/applications/networking/irc/quassel-webserver/default.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  nodePackages = callPackage ../../../../top-level/node-packages.nix {
+  nodePackages = callPackage ../../../../indices/node-packages.nix {
     neededNatives = [ python ];
     self = nodePackages;
     generated = ./quassel-webserver.nix;
diff --git a/pkgs/applications/networking/irc/shout/default.nix b/pkgs/applications/networking/irc/shout/default.nix
index 9d3e3ba449c3..95e2e946661f 100644
--- a/pkgs/applications/networking/irc/shout/default.nix
+++ b/pkgs/applications/networking/irc/shout/default.nix
@@ -3,7 +3,7 @@
 with stdenv.lib;
 
 let
-  nodePackages = callPackage (import ../../../../top-level/node-packages.nix) {
+  nodePackages = callPackage (import ../../../../indices/node-packages.nix) {
     neededNatives = [ python ] ++ optional (stdenv.isLinux) utillinux;
     self = nodePackages;
     generated = ./package.nix;
diff --git a/pkgs/development/compilers/ghcjs/base.nix b/pkgs/development/compilers/ghcjs/base.nix
index f8b861311d60..e634ea72a68e 100644
--- a/pkgs/development/compilers/ghcjs/base.nix
+++ b/pkgs/development/compilers/ghcjs/base.nix
@@ -161,7 +161,7 @@ in mkDerivation (rec {
         --with-gmp-libraries ${gmp.out}/lib
   '';
   passthru = let
-    ghcjsNodePkgs = callPackage ../../../top-level/node-packages.nix {
+    ghcjsNodePkgs = callPackage ../../../indices/node-packages.nix {
       generated = ./node-packages-generated.nix;
       self = ghcjsNodePkgs;
     };
diff --git a/pkgs/development/compilers/uhc/default.nix b/pkgs/development/compilers/uhc/default.nix
index d20057916805..f394daa64e95 100644
--- a/pkgs/development/compilers/uhc/default.nix
+++ b/pkgs/development/compilers/uhc/default.nix
@@ -1,5 +1,5 @@
 # Note: The Haskell package set used for building UHC is
-# determined in the file top-level/haskell-packages.nix.
+# determined in the file indices/haskell-packages.nix.
 { stdenv, coreutils, m4, libtool, clang, ghcWithPackages, fetchFromGitHub }:
 
 let wrappedGhc = ghcWithPackages (hpkgs: with hpkgs; [fgl vector syb uulib network binary hashable uhc-util mtl transformers directory containers array process filepath shuffle uuagc] );
diff --git a/pkgs/development/interpreters/python/cpython/2.6/default.nix b/pkgs/development/interpreters/python/cpython/2.6/default.nix
index 9a4c2d5b3981..5427b76b5559 100644
--- a/pkgs/development/interpreters/python/cpython/2.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.6/default.nix
@@ -103,7 +103,7 @@ let
       '';
 
     passthru = let
-      pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+      pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
     in rec {
       inherit libPrefix;
       inherit zlibSupport;
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 4a25382997c3..5c682927ca73 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -182,7 +182,7 @@ in stdenv.mkDerivation {
       '';
 
     passthru = let
-      pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+      pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
     in rec {
       inherit libPrefix sitePackages x11Support hasDistutilsCxxPatch;
       executable = libPrefix;
diff --git a/pkgs/development/interpreters/python/cpython/3.3/default.nix b/pkgs/development/interpreters/python/cpython/3.3/default.nix
index 6a543a8a0ee0..bfcc17c2a3a6 100644
--- a/pkgs/development/interpreters/python/cpython/3.3/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.3/default.nix
@@ -104,7 +104,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
index 623fa5d74f64..0d8dda4418c8 100644
--- a/pkgs/development/interpreters/python/cpython/3.4/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.4/default.nix
@@ -113,7 +113,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 7172e429f236..43965b27226f 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -112,7 +112,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index 4654a6e1cb61..d3872c841261 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -101,7 +101,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
index 1fd9eaee4303..addb0b6a81cb 100644
--- a/pkgs/development/interpreters/python/pypy/2.7/default.nix
+++ b/pkgs/development/interpreters/python/pypy/2.7/default.nix
@@ -124,7 +124,7 @@ let
     '';
 
     passthru = let
-      pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+      pythonPackages = callPackage ../../../../../indices/python-packages.nix {python=self; overrides=packageOverrides;};
     in rec {
       inherit zlibSupport libPrefix;
       executable = "pypy";
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f4b63b826403..6e97a8acd5ed 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -30,7 +30,7 @@ patchPythonScript() {
 
     # The magicalSedExpression will invoke a "$(basename "$f")", so
     # if you change $f to something else, be sure to also change it
-    # in pkgs/top-level/python-packages.nix!
+    # in pkgs/indices/python-packages.nix!
     # It also uses $program_PYTHONPATH.
     sed -i "$f" -re '@magicalSedExpression@'
 }
diff --git a/pkgs/development/libraries/qt-5/5.6/default.nix b/pkgs/development/libraries/qt-5/5.6/default.nix
index 687708d98efa..fc860ac8cbe6 100644
--- a/pkgs/development/libraries/qt-5/5.6/default.nix
+++ b/pkgs/development/libraries/qt-5/5.6/default.nix
@@ -4,7 +4,7 @@
 
 Before a major version update, make a copy of this directory. (We like to
 keep the old version around for a short time after major updates.) Add a
-top-level attribute to `top-level/all-packages.nix`.
+top-level attribute to `indices/all-packages.nix`.
 
 1. Update the URL in `maintainers/scripts/generate-qt.sh`.
 2. From the top of the Nixpkgs tree, run
diff --git a/pkgs/development/libraries/qt-5/5.7/default.nix b/pkgs/development/libraries/qt-5/5.7/default.nix
index 9c35e814a04e..5c0397666810 100644
--- a/pkgs/development/libraries/qt-5/5.7/default.nix
+++ b/pkgs/development/libraries/qt-5/5.7/default.nix
@@ -4,7 +4,7 @@
 
 Before a major version update, make a copy of this directory. (We like to
 keep the old version around for a short time after major updates.) Add a
-top-level attribute to `top-level/all-packages.nix`.
+top-level attribute to `indices/all-packages.nix`.
 
 1. Update the URL in `maintainers/scripts/generate-qt.sh`.
 2. From the top of the Nixpkgs tree, run
diff --git a/pkgs/development/libraries/subunit/default.nix b/pkgs/development/libraries/subunit/default.nix
index e4a767579ab7..32ed65befe0d 100644
--- a/pkgs/development/libraries/subunit/default.nix
+++ b/pkgs/development/libraries/subunit/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, check, cppunit, perl, pythonPackages }:
 
-# NOTE: for subunit python library see pkgs/top-level/python-packages.nix
+# NOTE: for subunit python library see pkgs/indices/python-packages.nix
 
 stdenv.mkDerivation rec {
   name = "subunit-${version}";
diff --git a/pkgs/tools/networking/airfield/default.nix b/pkgs/tools/networking/airfield/default.nix
index 3c8e96547259..7eb87ea830ff 100644
--- a/pkgs/tools/networking/airfield/default.nix
+++ b/pkgs/tools/networking/airfield/default.nix
@@ -3,7 +3,7 @@
 with stdenv.lib;
 
 let 
-  nodePackages = callPackage (import ../../../top-level/node-packages.nix) {
+  nodePackages = callPackage (import ../../../indices/node-packages.nix) {
     neededNatives = [python] ++ optional (stdenv.isLinux) utillinux;
     self = nodePackages;
     generated = ./package.nix;
diff --git a/pkgs/tools/networking/statsd/default.nix b/pkgs/tools/networking/statsd/default.nix
index 6f909a915ae3..6951bacf848f 100644
--- a/pkgs/tools/networking/statsd/default.nix
+++ b/pkgs/tools/networking/statsd/default.nix
@@ -3,7 +3,7 @@
 
 let
   self = recurseIntoAttrs (
-    callPackage ../../../top-level/node-packages.nix {
+    callPackage ../../../indices/node-packages.nix {
       inherit nodejs self;
       generated = callPackage ./node-packages.nix { inherit self; };
       overrides = {
diff --git a/test.nix b/test.nix
new file mode 100644
index 000000000000..0d2dde1ce4c8
--- /dev/null
+++ b/test.nix
@@ -0,0 +1,58 @@
+{ me   ? "0e4fbc0d4821f4b2c89b2f9c54f9da398753ae1e"
+, base ? "1c50bdd928cec055d2ca842e2cf567aba2584efc"
+}:
+
+rec {
+  inherit me base;
+
+  myNixpkgsFunc = import ./.; #import (builtins.fetchTarball "https://github.com/Ericson2314/nixpkgs/archive/${me}.tar.gz");
+  myNixpkgs = myNixpkgsFunc {};
+
+  baseNixpkgsFunc = import <nixpkgs>; #import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/${base}.tar.gz");
+  baseNixpkgs = baseNixpkgsFunc {};
+
+  #myTestsPass = (import ./nixpkgs/test/cross_system.nix).testsPass;
+
+  gcc6Same = myNixpkgs.gcc6 == baseNixpkgs.gcc6;
+  gcc5Same = myNixpkgs.gcc5 == baseNixpkgs.gcc5;
+  gcc49Same = myNixpkgs.gcc49 == baseNixpkgs.gcc49;
+  gcc48Same = myNixpkgs.gcc48 == baseNixpkgs.gcc48;
+  gcc45Same = myNixpkgs.gcc45 == baseNixpkgs.gcc45;
+  gccSame = gcc6Same && gcc5Same && gcc49Same && gcc45Same;
+
+  helloSame = rpiHello myNixpkgsFunc == rpiHello baseNixpkgsFunc;
+
+  customStdenv = npf: args: npf ({ config.replaceStdenv = { pkgs }: pkgs.stdenv // { inherit (pkgs) asdf; }; } // args);
+
+  helloCustomStdenv = rpiHello (customStdenv myNixpkgsFunc) == rpiHello (customStdenv baseNixpkgsFunc);
+  ghcCustomStdenv = (customStdenv myNixpkgsFunc {}).ghc == (customStdenv baseNixpkgsFunc {}).ghc;
+
+  darwinArgs = { system = "x86_64-darwin"; };
+  linuxArgs = { system = "x86_64-linux"; };
+  ghcDarwin = (myNixpkgsFunc darwinArgs).ghc == (baseNixpkgsFunc darwinArgs).ghc;
+  ghcLinux = (myNixpkgsFunc linuxArgs).ghc == (baseNixpkgsFunc linuxArgs).ghc;
+
+  testsPass = gccSame && helloSame && helloCustomStdenv && ghcCustomStdenv
+    && ghcDarwin && ghcLinux;
+
+  rpiHello = nixpkgsFunc: let
+      rpiCrossSystem = {
+        config = "armv6l-unknown-linux-gnueabi";
+        bigEndian = false;
+        arch = "arm";
+        float = "hard";
+        fpu = "vfp";
+        withTLS = true;
+        libc = "glibc";
+        platform = myNixpkgs.platforms.raspberrypi;
+        openssl.system = "linux-generic32";
+        gcc = {
+          arch = "armv6";
+          fpu = "vfp";
+          float = "softfp";
+          abi = "aapcs-linux";
+        };
+      };
+      rpiPkgs = nixpkgsFunc { crossSystem = rpiCrossSystem; };
+    in rpiPkgs.hello.crossDrv;
+}
