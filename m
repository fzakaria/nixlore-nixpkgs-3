From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] renode-bin, renode-unstable-bin: remove
Date: Fri, 11 Dec 2026 01:45:30 +0000
Message-ID: <600583.patch.1bbda6041fec@nixpkgs.nixlore.dev>
In-Reply-To: <600583@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583/commits/1bbda6041fec86c6801c67704bae14b09c5be53d
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source builds `renode` and `renode-unstable` support aarch64-linux
in addition to x86_64-linux, and do not need the autoPatchelf and
robotframework workarounds of the prebuilt tarballs.

Keep the old names as deprecated aliases to the source builds so users
can transition.
---
 doc/release-notes/rl-2705.section.md          |   2 +
 pkgs/by-name/re/renode-bin/package.nix        | 152 ------------------
 ...obotframework-isatty-detached-buffer.patch |  20 ---
 .../robotframework-python3.14-type-name.patch |  12 --
 .../re/renode-unstable-bin/package.nix        |  18 ---
 pkgs/by-name/re/renode-unstable-bin/update.sh |  23 ---
 pkgs/top-level/aliases.nix                    |   2 +
 7 files changed, 4 insertions(+), 225 deletions(-)
 delete mode 100644 pkgs/by-name/re/renode-bin/package.nix
 delete mode 100644 pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch
 delete mode 100644 pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch
 delete mode 100644 pkgs/by-name/re/renode-unstable-bin/package.nix
 delete mode 100755 pkgs/by-name/re/renode-unstable-bin/update.sh

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e6647f7570b8..2f1cfcc0217f 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -122,6 +122,8 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
deleted file mode 100644
index e0bfe96bcaf9..000000000000
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchurl,
-  fetchpatch,
-  autoPatchelfHook,
-  makeWrapper,
-  nix-update-script,
-  glibcLocales,
-  python3Packages,
-  dotnetCorePackages,
-  gtk-sharp-3_0,
-  gtk3,
-  gtk3-x11,
-  dconf,
-  cairo,
-  gdk-pixbuf,
-  glib,
-  libpng,
-  libx11,
-  libxcb,
-  libxrandr,
-  webkitgtk_4_1,
-  libayatana-appindicator,
-}:
-
-let
-  pythonLibs =
-    with python3Packages;
-    makePythonPath [
-      construct
-      docutils
-      psutil
-      pyyaml
-      requests
-      tkinter
-
-      # from tools/csv2resd/requirements.txt
-      construct
-
-      # from tools/execution_tracer/requirements.txt
-      pyelftools
-
-      # tests/requirements.txt pins robotframework==6.1
-      (robotframework.overridePythonAttrs (oldAttrs: rec {
-        version = "6.1";
-        src = fetchFromGitHub {
-          owner = "robotframework";
-          repo = "robotframework";
-          tag = "v${version}";
-          hash = "sha256-l1VupBKi52UWqJMisT2CVnXph3fGxB63mBVvYdM1NWE=";
-        };
-        patches = (oldAttrs.patches or [ ]) ++ [
-          (fetchpatch {
-            # utest: Improve filtering of output sugar for Python 3.13+
-            name = "python3.13-support.patch";
-            url = "https://github.com/robotframework/robotframework/commit/921e352556dc8538b72de1e693e2a244d420a26d.patch";
-            hash = "sha256-aSaror26x4kVkLVetPEbrJG4H1zstHsNWqmwqOys3zo=";
-          })
-          # typing.Union is types.UnionType since Python 3.14
-          ./robotframework-python3.14-type-name.patch
-          ./robotframework-isatty-detached-buffer.patch
-        ];
-      }))
-    ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "renode";
-  version = "1.17.1";
-
-  src = fetchurl {
-    url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux.tar.gz";
-    hash = "sha256-1H2y296o8cR81qK2z+CMGZOdVCn62aeTnocoA4eGe74=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    # bin/platform-lib/linux-x64/librenode.so
-    (lib.getLib stdenv.cc.cc)
-
-    # bin/platform-lib/linux-x64/renode-ui
-    cairo
-    gdk-pixbuf
-    glib
-    gtk3
-    libpng
-    libx11
-    libxcb
-    libxrandr
-  ];
-
-  # renode-ui dlopen()s these at runtime
-  runtimeDependencies = [
-    webkitgtk_4_1
-    libayatana-appindicator
-  ];
-
-  # renode-ui is a Neutralinojs app with its resources embedded in an ELF note;
-  # stripping it corrupts the binary and it can no longer load them
-  stripExclude = [ "renode-ui" ];
-
-  propagatedBuildInputs = [
-    gtk-sharp-3_0
-  ];
-
-  strictDeps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,libexec/renode}
-
-    mv * $out/libexec/renode
-    mv .renode-root $out/libexec/renode
-
-    makeWrapper "$out/libexec/renode/renode" "$out/bin/renode" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_10_0 ]}" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
-      --prefix PYTHONPATH : "${pythonLibs}" \
-      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
-    makeWrapper "$out/libexec/renode/renode-test" "$out/bin/renode-test" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_10_0 ]}" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
-      --prefix PYTHONPATH : "${pythonLibs}" \
-      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
-
-    substituteInPlace "$out/libexec/renode/renode-test" \
-      --replace '$PYTHON_RUNNER' '${python3Packages.python}/bin/python3'
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Virtual development framework for complex embedded systems";
-    homepage = "https://renode.io";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      otavio
-      znaniye
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch b/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch
deleted file mode 100644
index edcf49479f40..000000000000
--- a/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-Backport of https://github.com/robotframework/robotframework/commit/ca249542582f2b5d69a409e32bc7e11967ff7237
-
---- a/src/robot/utils/misc.py
-+++ b/src/robot/utils/misc.py
-@@ -114,14 +114,11 @@
- 
- 
- def isatty(stream):
--    # first check if buffer was detached
--    if hasattr(stream, 'buffer') and stream.buffer is None:
--        return False
-     if not hasattr(stream, 'isatty'):
-         return False
-     try:
-         return stream.isatty()
--    except ValueError:    # Occurs if file is closed.
-+    except ValueError:    # Occurs if stream is closed or its buffer is detached.
-         return False
- 
- 
diff --git a/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch b/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch
deleted file mode 100644
index 70399d8333f2..000000000000
--- a/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/src/robot/utils/robottypes.py
-+++ b/src/robot/utils/robottypes.py
-@@ -84,6 +84,9 @@
- 
-     For example, 'integer' instead of 'int' and 'file' instead of 'TextIOWrapper'.
-     """
-+    # With Python 3.14+ `Union` is `types.UnionType` and it has no `_name`.
-+    if item is Union or is_union(item):
-+        return 'Union'
-     if getattr(item, '__origin__', None):
-         item = item.__origin__
-     if hasattr(item, '_name') and item._name:
diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
deleted file mode 100644
index 2b60d37b4a77..000000000000
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  fetchurl,
-  renode-bin,
-}:
-
-renode-bin.overrideAttrs (
-  finalAttrs: _: {
-    pname = "renode-unstable";
-    version = "1.17.1+20261210gita821b3141";
-
-    src = fetchurl {
-      url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-OlC47MzBVp6MSfsf4sRjqytqUzRPnb7Z6ugXHfAOCDQ=";
-    };
-
-    passthru.updateScript = ./update.sh;
-  }
-)
diff --git a/pkgs/by-name/re/renode-unstable-bin/update.sh b/pkgs/by-name/re/renode-unstable-bin/update.sh
deleted file mode 100755
index 00f8c668a265..000000000000
--- a/pkgs/by-name/re/renode-unstable-bin/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts coreutils curl gnugrep gnused pup
-
-set -euo pipefail
-
-latestVersion=$(
-  curl -sS https://builds.renode.io \
-    | pup 'a text{}' \
-    | grep -oE '^renode-[0-9.]+\+[0-9]{8}git[0-9a-f]+\.linux\.tar\.gz$' \
-    | sed -E 's/^renode-(([0-9.]+)\+([0-9]{8})git[0-9a-f]+)\.linux\.tar\.gz$/\3 \1/' \
-    | sort -k1,1n -k2,2V \
-    | tail -n1 \
-    | cut -d' ' -f2
-)
-
-if [[ -z "$latestVersion" ]]; then
-  echo "error: could not find the latest nightly on https://builds.renode.io" >&2
-  exit 1
-fi
-
-update-source-version renode-unstable-bin "$latestVersion" \
-  --file=pkgs/by-name/re/renode-unstable-bin/package.nix \
-  --system=x86_64-linux
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4cddd0a60cda..8085559ba629 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2524,6 +2524,8 @@ mapAliases {
   remodel = throw "'remodel' has been removed because it was unmaintained upstream, deprecated in favor of 'lune'"; # Added 2026-05-08
   remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
   renderizer = throw "'renderizer' has been removed as its upstream repository was deleted."; # Added 2026-09-04
+  renode-bin = warnAlias "'renode-bin' has been removed in favor of 'renode', which is built from source" renode; # Added 2026-12-10
+  renode-unstable-bin = warnAlias "'renode-unstable-bin' has been removed in favor of 'renode-unstable', which is built from source" renode-unstable; # Added 2026-12-10
   rep-gtk = throw "'rep-gtk' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-08-03
   resp-app = throw "'resp-app' has been replaced by 'redisinsight'"; # Added 2025-12-17
   responsively-app = throw "'responsively-app' has been removed due to lack of maintenance upstream."; # Added 2025-06-25
