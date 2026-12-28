From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-delta: init at 0.33.0
Date: Mon, 28 Dec 2026 07:29:42 +0000
Message-ID: <608373.patch.f09b22fdc0c1@nixpkgs.nixlore.dev>
In-Reply-To: <608373@nixpkgs.nixlore.dev>
References: <608373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373/commits/f09b22fdc0c1cadd1b45f14ed79e879ffd81dfa0
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214 Free)
---
 pkgs/by-name/ze/zed-delta/package.nix | 201 ++++++++++++++++++++++++++
 1 file changed, 201 insertions(+)
 create mode 100644 pkgs/by-name/ze/zed-delta/package.nix

diff --git a/pkgs/by-name/ze/zed-delta/package.nix b/pkgs/by-name/ze/zed-delta/package.nix
new file mode 100644
index 000000000000..5c1d14b1afeb
--- /dev/null
+++ b/pkgs/by-name/ze/zed-delta/package.nix
@@ -0,0 +1,201 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  patchelf,
+  desktop-file-utils,
+  glibc,
+  versionCheckHook,
+
+  # Runtime libraries
+  vulkan-loader,
+  libglvnd,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcb-util,
+  libxcb-cursor,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
+  libxcb-wm,
+  libxcursor,
+  libxrandr,
+  libxi,
+  libxext,
+  libxrender,
+  libxfixes,
+  fontconfig,
+  freetype,
+  openssl,
+  zlib,
+  alsa-lib,
+}:
+
+let
+  version = "0.33.0";
+  srcs = {
+    aarch64-linux = fetchurl {
+      url = "https://releases.delta.dev/releases/stable/${version}/delta-linux-aarch64.tar.gz";
+      hash = "sha256-4Gxv9RrEF9BRUrLr+0QKLBcvyp1QYVH7iXU8Rz6o86I=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://releases.delta.dev/releases/stable/${version}/delta-linux-x86_64.tar.gz";
+      hash = "sha256-lZADQhEOUdw2aoD2AzhtepsNyj1Lz11h8A31sk9JM/A=";
+    };
+  };
+  src =
+    srcs.${stdenvNoCC.hostPlatform.system}
+      or (throw "zed-delta: unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  runtimeLibs = [
+    stdenv.cc.cc.lib
+    vulkan-loader
+    libglvnd
+    wayland
+    libxkbcommon
+    libx11
+    libxcb
+    libxcb-util
+    libxcb-cursor
+    libxcb-image
+    libxcb-keysyms
+    libxcb-render-util
+    libxcb-wm
+    libxcursor
+    libxrandr
+    libxi
+    libxext
+    libxrender
+    libxfixes
+    fontconfig
+    freetype
+    openssl
+    zlib
+    alsa-lib
+  ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeLibs;
+in
+stdenvNoCC.mkDerivation {
+  pname = "delta";
+  inherit version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    patchelf
+  ];
+
+  nativeInstallCheckInputs = [
+    desktop-file-utils
+    glibc.bin
+    versionCheckHook
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  # Generic fixup would shrink RPATHs needed by dlopen'd libraries.
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    appDir="$out/opt/delta"
+    mkdir -p "$appDir" "$out/bin" "$out/share/applications"
+    cp -a . "$appDir/"
+    chmod -R u+w "$appDir"
+
+    # Nixpkgs' libxkbcommon embeds the matching xkeyboard-config store path;
+    # the bundled build expects /usr/share/X11/xkb.
+    rm "$appDir/lib/libxkbcommon.so.0" "$appDir/lib/libxkbcommon-x11.so.0"
+
+    # Keep the shipped libc++, libc++abi, and libunwind ahead of Nix libs.
+    rpath="$appDir/lib:${runtimeLibraryPath}:\$ORIGIN/../lib:\$ORIGIN"
+    find "$appDir" -type f \( -perm -0100 -o -name '*.so' -o -name '*.so.*' \) -print0 |
+    while IFS= read -r -d "" elf; do
+      if patchelf --print-rpath "$elf" >/dev/null 2>&1; then
+        patchelf --set-rpath "$rpath" "$elf"
+        if patchelf --print-interpreter "$elf" >/dev/null 2>&1; then
+          patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" "$elf"
+        fi
+      fi
+    done
+
+    # Transitive dlopen calls (including the Vulkan ICD chain) also need
+    # LD_LIBRARY_PATH, not only the executable's RPATH.
+    makeWrapper "$appDir/bin/delta" "$out/bin/delta" \
+      --prefix LD_LIBRARY_PATH : "$appDir/lib:${runtimeLibraryPath}" \
+      --set DELTA_UPDATE_EXPLANATION \
+        "Delta is managed by Nix; update Nixpkgs to install a newer release."
+    if [ -x "$appDir/bin/delta-app" ]; then
+      makeWrapper "$appDir/bin/delta-app" "$out/bin/delta-app" \
+        --prefix LD_LIBRARY_PATH : "$appDir/lib:${runtimeLibraryPath}" \
+        --set DELTA_UPDATE_EXPLANATION \
+          "Delta is managed by Nix; update Nixpkgs to install a newer release."
+    fi
+
+    cp -a "$appDir/share/icons" "$out/share/icons"
+
+    # Route legacy app entries through the CLI so URLs reach the app.
+    # CLI entries already carry the arguments appropriate to their release.
+    for desktopFile in "$appDir"/share/applications/*.desktop; do
+      output="$out/share/applications/$(basename "$desktopFile")"
+      if grep -q '^Exec=delta-app ' "$desktopFile"; then
+        substitute "$desktopFile" "$output" \
+          --replace-fail "Exec=delta-app " "Exec=$out/bin/delta open "
+      else
+        substitute "$desktopFile" "$output" \
+          --replace-fail "Exec=delta " "Exec=$out/bin/delta "
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    desktop-file-validate "$out/share/applications/"*.desktop
+    grep -F "DELTA_UPDATE_EXPLANATION" "$out/bin/delta"
+    if [ -x "$out/bin/delta-app" ]; then
+      grep -F "DELTA_UPDATE_EXPLANATION" "$out/bin/delta-app"
+      for desktopFile in "$out"/share/applications/*.desktop; do
+        grep -Fx "Exec=$out/bin/delta open %U" "$desktopFile"
+      done
+    fi
+
+    find "$out/opt/delta" -type f \( -perm -0100 -o -name '*.so' -o -name '*.so.*' \) -print0 |
+    while IFS= read -r -d "" elf; do
+      if patchelf --print-rpath "$elf" >/dev/null 2>&1; then
+        ldd "$elf"
+      fi
+    done > ldd.log
+
+    if grep -q 'not found' ldd.log; then
+      echo "unresolved shared-library dependencies remain" >&2
+      exit 1
+    fi
+    grep -F "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0" ldd.log
+    grep -F "${lib.getLib libxkbcommon}/lib/libxkbcommon-x11.so.0" ldd.log
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "AI-native code editor and collaboration platform";
+    homepage = "https://delta.dev";
+    downloadPage = "https://delta.dev/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "delta";
+    platforms = builtins.attrNames srcs;
+  };
+}
