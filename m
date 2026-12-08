From: "Ninja3047" <1284324+Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ida-pro: support aarch64-linux and aarch64-darwin
Date: Tue, 08 Dec 2026 22:40:48 +0000
Message-ID: <599610.patch.0046769201b4@nixpkgs.nixlore.dev>
In-Reply-To: <599610@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610/commits/0046769201b469c664ee888e7cd4e8910d12c629
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208224048.48oLWgjqMsZP_d0T20Vn-qIep6Csv2RrtETwL6KjZ_c@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/id/ida-pro/darwin.nix  |  43 ++++++
 pkgs/by-name/id/ida-pro/linux.nix   | 187 +++++++++++++++++++++++++
 pkgs/by-name/id/ida-pro/package.nix | 206 ++++++----------------------
 3 files changed, 272 insertions(+), 164 deletions(-)
 create mode 100644 pkgs/by-name/id/ida-pro/darwin.nix
 create mode 100644 pkgs/by-name/id/ida-pro/linux.nix

diff --git a/pkgs/by-name/id/ida-pro/darwin.nix b/pkgs/by-name/id/ida-pro/darwin.nix
new file mode 100644
index 000000000000..f02911c7e315
--- /dev/null
+++ b/pkgs/by-name/id/ida-pro/darwin.nix
@@ -0,0 +1,43 @@
+{
+  stdenvNoCC,
+  unzip,
+  makeWrapper,
+  pname,
+  version,
+  src,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    installDir="$TMPDIR/ida-install"
+    mkdir -p "$installDir" "$out/Applications" "$out/bin"
+    ./*.app/Contents/MacOS/osx-arm64 --mode unattended --prefix "$installDir"
+
+    app="$out/Applications/${meta.mainDarwinApp}"
+    cp -R "$installDir"/*.app "$app"
+    makeWrapper "$app/Contents/MacOS/ida" "$out/bin/ida" \
+      --set IDADIR "$app/Contents/MacOS"
+
+    runHook postInstall
+  '';
+
+  # Preserve the vendor's bundle layout and embedded code signatures.
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/id/ida-pro/linux.nix b/pkgs/by-name/id/ida-pro/linux.nix
new file mode 100644
index 000000000000..d0f476c1e3d8
--- /dev/null
+++ b/pkgs/by-name/id/ida-pro/linux.nix
@@ -0,0 +1,187 @@
+{
+  lib,
+  pkgs,
+  pname,
+  version,
+  src,
+  meta,
+  extraFiles,
+  hexPatches,
+}:
+let
+  pythonForIDA = pkgs.python313.withPackages (ps: with ps; [ rpyc ]);
+
+  # stdenv's patchelf corrupts the bundled Shiboken library, and 0.19.2 leaves
+  # git-ida crashing after its interpreter and RPATH are rewritten.
+  # Drop this override once patchelfUnstable includes the 0.19.3 fixes.
+  patchelf = pkgs.patchelfUnstable.overrideAttrs (
+    finalAttrs: _: {
+      version = "0.19.3";
+      src = pkgs.fetchFromGitHub {
+        owner = "NixOS";
+        repo = "patchelf";
+        tag = finalAttrs.version;
+        hash = "sha256-jeHuH5wi8yEs148ApY636xkVhp4jT5tRZHTluW4AQtY=";
+      };
+    }
+  );
+
+  patchScript = lib.concatMapStringsSep "\n" (
+    p:
+    let
+      forcecntDecl = lib.optionalString (p ? assertCount) "my $forcecnt = ${toString p.assertCount};";
+    in
+    ''
+      perl -0777 -pi -e '${forcecntDecl} my $cnt = (s/\Q''${\pack("H*","${p.from}")}\E/''${\pack("H*","${p.to}")}/g) || 0; die "Expected $forcecnt substitutions, did $cnt\n" if defined $forcecnt && $cnt != $forcecnt' "$IDADIR/${p.filename}"
+    ''
+  ) hexPatches;
+in
+pkgs.stdenv.mkDerivation rec {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  desktopItem = pkgs.makeDesktopItem {
+    name = "ida-pro";
+    exec = "ida";
+    comment = meta.description;
+    desktopName = "IDA Pro";
+    genericName = "Interactive Disassembler";
+    categories = [ "Development" ];
+    startupWMClass = "IDA";
+  };
+  desktopItems = [ desktopItem ];
+
+  nativeBuildInputs = with pkgs; [
+    patchelf
+    makeWrapper
+    copyDesktopItems
+    autoPatchelfHook
+    perl
+  ];
+
+  # We just get a runfile in $src, so no need to unpack it.
+  dontUnpack = true;
+
+  # Add everything to the RPATH, in case IDA decides to dlopen things.
+  runtimeDependencies = with pkgs; [
+    cairo
+    dbus
+    fontconfig
+    freetype
+    glib
+    gtk3
+    libdrm
+    libGL
+    libkrb5
+    libsecret
+    libunwind
+    libxkbcommon
+    libsecret
+    openssl.out
+    stdenv.cc.cc
+    libice
+    libsm
+    libx11
+    libxau
+    libxcb
+    libxext
+    libxi
+    libxrender
+    libxcb-image
+    libxcb-keysyms
+    libxcb-render-util
+    libxcb-wm
+    zlib
+    curl.out
+    pythonForIDA
+  ];
+  autoPatchelfIgnoreMissingDeps = [
+    "libQt6WaylandCompositor.so.6"
+    "libQt6WlShellIntegration.so.6"
+  ];
+  buildInputs =
+    runtimeDependencies
+    ++ (with pkgs; qt6.qtbase.propagatedBuildInputs ++ qt6.qtwayland.propagatedBuildInputs);
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    function print_debug_info() {
+      if [ -f installbuilder_installer.log ]; then
+        cat installbuilder_installer.log
+      else
+        echo "No debug information available."
+      fi
+    }
+
+    trap print_debug_info EXIT
+
+    mkdir -p $out/bin $out/lib $out/opt/.local/share/applications
+
+    # IDA depends on quite some things extracted by the runfile, so first extract everything
+    # into $out/opt, then remove the unnecessary files and directories.
+    IDADIR="$out/opt"
+    # IDA doesn't always honor `--prefix`, so we need to hack and set $HOME here.
+    HOME="$out/opt"
+
+    ${
+      if pkgs.stdenv.hostPlatform.isAarch64 then
+        ''
+          # Running the loader directly crashes under QEMU. A short interpreter
+          # path lets patchelf leave the installer's appended payload in place.
+          install -m 700 "$src" ida-installer.run
+          ln -s "$(cat "$NIX_CC/nix-support/dynamic-linker")" ida-installer-ld
+          patchelf --set-interpreter ./ida-installer-ld ida-installer.run
+          ./ida-installer.run --mode unattended --debuglevel 4 --prefix $IDADIR
+        ''
+      else
+        ''
+          # Invoke the installer with the dynamic loader directly, avoiding the need
+          # to copy it to fix permissions and patch the executable.
+          $(cat $NIX_CC/nix-support/dynamic-linker) $src \
+            --mode unattended --debuglevel 4 --prefix $IDADIR
+        ''
+    }
+
+    ${patchScript}
+
+    # Link the exported libraries to the output.
+    for lib in $IDADIR/*.so $IDADIR/*.so.6; do
+      ln -s $lib $out/lib/$(basename $lib)
+    done
+
+    # Manually patch libraries that dlopen stuff.
+    patchelf --add-needed libpython3.13.so $out/lib/libida.so
+    patchelf --add-needed libcrypto.so $out/lib/libida.so
+    patchelf --add-needed libsecret-1.so.0 $out/lib/libida.so
+
+    # Some libraries come with the installer.
+    addAutoPatchelfSearchPath $IDADIR
+
+    # Link the binaries to the output.
+    # Also, hack the PATH so that pythonForIDA is used over the system python.
+    for bb in ida; do
+      wrapProgram $IDADIR/$bb \
+        --set IDADIR $IDADIR \
+        --prefix QT_PLUGIN_PATH : $IDADIR/plugins \
+        --prefix PYTHONPATH : $out/bin/idalib/python \
+        --prefix PATH : ${pythonForIDA}/bin:$IDADIR \
+        --prefix LD_LIBRARY_PATH : $out/lib
+      ln -s $IDADIR/$bb $out/bin/$bb
+    done
+
+    if [ -n "${extraFiles}" ]
+      then cp -r "${extraFiles}"/* $out/opt/
+    fi
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/id/ida-pro/package.nix b/pkgs/by-name/id/ida-pro/package.nix
index acd07b7b634f..263dca9e2082 100644
--- a/pkgs/by-name/id/ida-pro/package.nix
+++ b/pkgs/by-name/id/ida-pro/package.nix
@@ -11,180 +11,58 @@
   ...
 }:
 let
-  pythonForIDA = pkgs.python313.withPackages (ps: with ps; [ rpyc ]);
-
-  # stdenv's patchelf corrupts the bundled Shiboken library, and 0.19.2 leaves
-  # git-ida crashing after its interpreter and RPATH are rewritten.
-  # Drop this override once patchelfUnstable includes the 0.19.3 fixes.
-  patchelf = pkgs.patchelfUnstable.overrideAttrs (
-    finalAttrs: _: {
-      version = "0.19.3";
-      src = pkgs.fetchFromGitHub {
-        owner = "NixOS";
-        repo = "patchelf";
-        tag = finalAttrs.version;
-        hash = "sha256-jeHuH5wi8yEs148ApY636xkVhp4jT5tRZHTluW4AQtY=";
-      };
-    }
-  );
-
-  patchScript = lib.concatMapStringsSep "\n" (
-    p:
-    let
-      forcecntDecl = lib.optionalString (p ? assertCount) "my $forcecnt = ${toString p.assertCount};";
-    in
-    ''
-      perl -0777 -pi -e '${forcecntDecl} my $cnt = (s/\Q''${\pack("H*","${p.from}")}\E/''${\pack("H*","${p.to}")}/g) || 0; die "Expected $forcecnt substitutions, did $cnt\n" if defined $forcecnt && $cnt != $forcecnt' "$IDADIR/${p.filename}"
-    ''
-  ) hexPatches;
-in
-pkgs.stdenv.mkDerivation rec {
+  inherit (pkgs.stdenv.hostPlatform) isDarwin system;
   pname = "ida-pro";
   version = "9.5.261026";
-  strictDeps = true;
-  __structuredAttrs = true;
 
-  src = pkgs.requireFile {
-    name = "ida-pro_95_x64linux.run";
-    url = "https://my.hex-rays.com/";
-    hash = "sha256-+LvHkEq3qxuGS7qmmDdDltUq+s08OUA9tt/y0M81UHU=";
+  installers = {
+    x86_64-linux = {
+      name = "ida-pro_95_x64linux.run";
+      hash = "sha256-+LvHkEq3qxuGS7qmmDdDltUq+s08OUA9tt/y0M81UHU=";
+    };
+    aarch64-linux = {
+      name = "ida-pro_95_armlinux.run";
+      hash = "sha256-UNc9ifrwUJMT6CPJOFuo3tVjm43MjiBxNXzoc+YABwk=";
+    };
+    aarch64-darwin = {
+      name = "ida-pro_95_armmac.app.zip";
+      hash = "sha256-Z7PUAHMBs0cU5Ya8JNJk70mKpyWwlePWO1WFQ7T5UB8=";
+    };
   };
 
-  desktopItem = pkgs.makeDesktopItem {
-    name = "ida-pro";
-    exec = "ida";
-    comment = meta.description;
-    desktopName = "IDA Pro";
-    genericName = "Interactive Disassembler";
-    categories = [ "Development" ];
-    startupWMClass = "IDA";
-  };
-  desktopItems = [ desktopItem ];
-
-  nativeBuildInputs = with pkgs; [
-    patchelf
-    makeWrapper
-    copyDesktopItems
-    autoPatchelfHook
-    perl
-  ];
-
-  # We just get a runfile in $src, so no need to unpack it.
-  dontUnpack = true;
-
-  # Add everything to the RPATH, in case IDA decides to dlopen things.
-  runtimeDependencies = with pkgs; [
-    cairo
-    dbus
-    fontconfig
-    freetype
-    glib
-    gtk3
-    libdrm
-    libGL
-    libkrb5
-    libsecret
-    libunwind
-    libxkbcommon
-    libsecret
-    openssl.out
-    stdenv.cc.cc
-    libice
-    libsm
-    libx11
-    libxau
-    libxcb
-    libxext
-    libxi
-    libxrender
-    libxcb-image
-    libxcb-keysyms
-    libxcb-render-util
-    libxcb-wm
-    zlib
-    curl.out
-    pythonForIDA
-  ];
-  autoPatchelfIgnoreMissingDeps = [
-    "libQt6WaylandCompositor.so.6"
-    "libQt6WlShellIntegration.so.6"
-  ];
-  buildInputs =
-    runtimeDependencies
-    ++ (with pkgs; qt6.qtbase.propagatedBuildInputs ++ qt6.qtwayland.propagatedBuildInputs);
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    function print_debug_info() {
-      if [ -f installbuilder_installer.log ]; then
-        cat installbuilder_installer.log
-      else
-        echo "No debug information available."
-      fi
-    }
-
-    trap print_debug_info EXIT
+  src = pkgs.requireFile (installers.${system} // { url = "https://my.hex-rays.com/"; });
 
-    mkdir -p $out/bin $out/lib $out/opt/.local/share/applications
-
-    # IDA depends on quite some things extracted by the runfile, so first extract everything
-    # into $out/opt, then remove the unnecessary files and directories.
-    IDADIR="$out/opt"
-    # IDA doesn't always honor `--prefix`, so we need to hack and set $HOME here.
-    HOME="$out/opt"
-
-    # Invoke the installer with the dynamic loader directly, avoiding the need
-    # to copy it to fix permissions and patch the executable.
-    $(cat $NIX_CC/nix-support/dynamic-linker) $src \
-      --mode unattended --debuglevel 4 --prefix $IDADIR
-
-    ${patchScript}
-
-    # Link the exported libraries to the output.
-    for lib in $IDADIR/*.so $IDADIR/*.so.6; do
-      ln -s $lib $out/lib/$(basename $lib)
-    done
-
-    # Manually patch libraries that dlopen stuff.
-    patchelf --add-needed libpython3.13.so $out/lib/libida.so
-    patchelf --add-needed libcrypto.so $out/lib/libida.so
-    patchelf --add-needed libsecret-1.so.0 $out/lib/libida.so
-
-    # Some libraries come with the installer.
-    addAutoPatchelfSearchPath $IDADIR
-
-    # Link the binaries to the output.
-    # Also, hack the PATH so that pythonForIDA is used over the system python.
-    for bb in ida; do
-      wrapProgram $IDADIR/$bb \
-        --set IDADIR $IDADIR \
-        --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms \
-        --prefix PYTHONPATH : $out/bin/idalib/python \
-        --prefix PATH : ${pythonForIDA}/bin:$IDADIR \
-        --prefix LD_LIBRARY_PATH : $out/lib
-      ln -s $IDADIR/$bb $out/bin/$bb
-    done
-
-    if [ -n "${extraFiles}" ]
-      then cp -r "${extraFiles}"/* $out/opt/
-    fi
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "The world's smartest and most feature-full disassembler";
     homepage = "https://hex-rays.com/ida-pro/";
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     mainProgram = "ida";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       msanft
       yanmaani
     ];
-    platforms = [ "x86_64-linux" ]; # Right now, the installation script only supports Linux.
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames installers;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
-}
+in
+if isDarwin then
+  assert lib.assertMsg (
+    extraFiles == "" && hexPatches == [ ]
+  ) "ida-pro: extraFiles and hexPatches are only supported on Linux";
+  pkgs.callPackage ./darwin.nix {
+    inherit pname version src;
+    meta = meta // {
+      mainDarwinApp = "IDA Professional ${lib.versions.majorMinor version}.app";
+    };
+  }
+else
+  pkgs.callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      extraFiles
+      hexPatches
+      ;
+  }
