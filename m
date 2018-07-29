From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gobject-introspection: replace shlib path patch
Date: Sun, 29 Jul 2018 05:49:41 +0000
Message-ID: <44187.patch.51c8e2d0257a@nixpkgs.nixlore.dev>
In-Reply-To: <44187@nixpkgs.nixlore.dev>
References: <44187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44187/commits/51c8e2d0257a3f959e955e1239427458cb5dfeac
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hadn't been parsing ldd output correctly, and this Nix-specific
patch appears to have been an attempt to work around the bug. However,
this patch still didn't parse ldd output fully correctly.

Meanwhile, upstream recently landed a patch on their master branch to
make ldd output parsing work across all their supported platforms, which
in my testing appears to give correct results on NixOS across a large
sample of GNOME libraries.

So this commit replaces the Nix-specific ldd-parsing patch with a
backport of upstream's version, which can then be dropped entirely once
upstream ships a new release and nixpkgs upgrades to it.

The only backporting required was that upstream is now maintaining both
their old autotools build system as well as a new Meson-based build, so
I used filterdiff to strip out the part of the patch which touched
meson.build, leaving only the Makefile.am equivalent behind.

In addition to the above changes, this upstream patch required Python 3,
so I also changed the Python major version used in the
gobject-introspection tools.
---
 .../absolute_shlib_path.patch                 | 119 ------------------
 .../gobject-introspection/default.nix         |  19 ++-
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 15 insertions(+), 125 deletions(-)
 delete mode 100644 pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch

diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
deleted file mode 100644
index 6a112aedcc05..000000000000
--- a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
+++ /dev/null
@@ -1,119 +0,0 @@
---- a/giscanner/scannermain.py
-+++ b/giscanner/scannermain.py
-@@ -100,6 +100,39 @@
-     return group
- 
- 
-+def _get_default_fallback_libpath():
-+    # Newer multiple-output-optimized stdenv has an environment variable
-+    # $outputLib which in turn specifies another variable which then is used as
-+    # the destination for the library contents (${!outputLib}/lib).
-+    store_path = os.environ.get(os.environ.get("outputLib"))
-+    if store_path is None:
-+        outputs = os.environ.get("outputs", "out").split()
-+        if "lib" in outputs:
-+            # For multiple output derivations let's try whether there is a $lib
-+            # environment variable and use that as the base store path.
-+            store_path = os.environ.get("lib")
-+        elif "out" in outputs:
-+            # Otherwise we have a single output derivation, so the libraries
-+            # most certainly will end up in "$out/lib".
-+            store_path = os.environ.get("out")
-+
-+    if store_path is not None:
-+        # Even if we have a $lib as output, there still should be a $lib/lib
-+        # directory.
-+        return os.path.join(store_path, 'lib')
-+    else:
-+        # If we haven't found a possible scenario, let's return an empty string
-+        # so that the shared library won't be prepended with a path.
-+        #
-+        # Note that this doesn't mean that all hope is lost, because after all
-+        # we can still use --fallback-library-path to set one.
-+        #
-+        # Also, we're not returning None, because that would make it very
-+        # difficult to disable adding fallback paths altogether using something
-+        # like: --fallback-library-path=""
-+        return ""
-+
-+
- def _get_option_parser():
-     parser = optparse.OptionParser('%prog [options] sources')
-     parser.add_option('', "--quiet",
-@@ -209,6 +242,10 @@
-     parser.add_option("", "--filelist",
-                       action="store", dest="filelist", default=[],
-                       help="file containing headers and sources to be scanned")
-+    parser.add_option("", "--fallback-library-path",
-+                      action="store", dest="fallback_libpath",
-+                      default=_get_default_fallback_libpath(),
-+                      help="Path to prepend to unknown shared libraries")
- 
-     group = get_preprocessor_option_group(parser)
-     parser.add_option_group(group)
---- a/giscanner/shlibs.py
-+++ b/giscanner/shlibs.py
-@@ -63,6 +63,11 @@
-         pattern = "([^\s]*lib*%s[^A-Za-z0-9_-][^\s\(\)]*)"
-     return re.compile(pattern % re.escape(library_name))
- 
-+def _ldd_library_nix_pattern(library_name):
-+    nix_store_dir = re.escape('@nixStoreDir@'.rstrip('/'))
-+    pattern = r'(%s(?:/[^/]*)+lib%s[^A-Za-z0-9_-][^\s\(\)]*)'
-+    return re.compile(pattern % (nix_store_dir, re.escape(library_name)))
-+
- 
- # This is a what we do for non-la files. We assume that we are on an
- # ELF-like system where ldd exists and the soname extracted with ldd is
-@@ -112,7 +117,7 @@
-         proc = subprocess.Popen(args, stdout=subprocess.PIPE)
-         patterns = {}
-         for library in libraries:
--            patterns[library] = _ldd_library_pattern(library)
-+            patterns[library] = (_ldd_library_pattern(library), _ldd_library_nix_pattern(library))
- 
-         shlibs = []
-         for line in proc.stdout:
-@@ -122,11 +127,14 @@
-             # possible for the name of the binary to match _ldd_library_pattern.
-             if line == binary.args[0] + ':\n':
-                 continue
--            for library, pattern in patterns.items():
--                m = pattern.search(line)
-+            for library, (pattern, nix_pattern) in patterns.items():
-+                if line.find('@nixStoreDir@') != -1:
-+                    m = nix_pattern.search(line)
-+                else:
-+                    m = pattern.search(line)
-                 if m:
-                     del patterns[library]
--                    shlibs.append(m.group(1))
-+                    shlibs.append(os.path.join(options.fallback_libpath, m.group(1)))
-                     break
- 
-         if len(patterns) > 0:
---- a/giscanner/utils.py
-+++ b/giscanner/utils.py
-@@ -113,17 +113,11 @@
-     if dlname is None:
-         return None
- 
--    # Darwin uses absolute paths where possible; since the libtool files never
--    # contain absolute paths, use the libdir field
--    if platform.system() == 'Darwin':
--        dlbasename = os.path.basename(dlname)
--        libdir = _extract_libdir_field(la_file)
--        if libdir is None:
--            return dlbasename
--        return libdir + '/' + dlbasename
--    # From the comments in extract_libtool(), older libtools had
--    # a path rather than the raw dlname
--    return os.path.basename(dlname)
-+    dlbasename = os.path.basename(dlname)
-+    libdir = _extract_libdir_field(la_file)
-+    if libdir is None:
-+        return dlbasename
-+    return libdir + '/' + dlbasename
- 
- 
- def extract_libtool(la_file):
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index f5ab5005bad4..a76f39438049 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -2,6 +2,8 @@
 , libintl, cctools, cairo, gnome3
 , substituteAll, nixStoreDir ? builtins.storeDir
 , x11Support ? true
+# remove these after the next upstream release:
+, runCommand, patchutils, autoreconfHook
 }:
 # now that gobjectIntrospection creates large .gir files (eg gtk3 case)
 # it may be worth thinking about using multiple derivation outputs
@@ -24,7 +26,10 @@ stdenv.mkDerivation rec {
   outputBin = "dev";
   outputMan = "dev"; # tiny pages
 
-  nativeBuildInputs = [ pkgconfig libintl ];
+  # autoreconfHook is only required with upstream patch a41abe1, which touches
+  # a Makefile.am. It can be removed along with the patch below after the next
+  # upstream release.
+  nativeBuildInputs = [ autoreconfHook pkgconfig libintl ];
   buildInputs = [ flex bison python setupHook/*move .gir*/ ]
     ++ stdenv.lib.optional stdenv.isDarwin cctools;
   propagatedBuildInputs = [ libffi glib ];
@@ -39,10 +44,14 @@ stdenv.mkDerivation rec {
   setupHook = ./setup-hook.sh;
 
   patches = [
-    (substituteAll {
-      src = ./absolute_shlib_path.patch;
-      inherit nixStoreDir;
-    })
+    # backport upstream patch a41abe1 to 1.56.*, which didn't use Meson
+    # https://gitlab.gnome.org/GNOME/gobject-introspection/commit/a41abe1868a693387cd5cf85567cf2e0fd6c62df
+    (runCommand "parse-ldd-output.patch" { } ''
+      ${patchutils}/bin/filterdiff --clean --exclude="*/meson.build" ${fetchurl {
+        url = "https://gitlab.gnome.org/GNOME/gobject-introspection/commit/a41abe1868a693387cd5cf85567cf2e0fd6c62df.diff";
+        sha256 = "0b3ighkr3gyhhvbm2vhipgdlcx7yvxrrf0kqgl182h8k6ygn5ydv";
+      }} > $out
+    '')
   ] ++ stdenv.lib.optional x11Support # https://github.com/NixOS/nixpkgs/issues/34080
     (substituteAll {
       src = ./absolute_gir_path.patch;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a1746a21e5e..da3b70109ff1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9446,7 +9446,7 @@ with pkgs;
   gobjectIntrospection = callPackage ../development/libraries/gobject-introspection {
     nixStoreDir = config.nix.storeDir or builtins.storeDir;
     inherit (darwin) cctools;
-    python = python2;
+    python = python3;
   };
 
   goocanvas = callPackage ../development/libraries/goocanvas { };
