From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-desktop: init at 19.39161.1
Date: Sat, 14 Nov 2026 06:48:06 +0000
Message-ID: <587988.patch.a62e67e29c63@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988/commits/a62e67e29c63b2770063cc6aca13f598d969b576
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Desktop, claude-opus-5-5
---
 pkgs/by-name/cl/claude-desktop/package.nix | 270 +++++++++++++++++++++
 pkgs/by-name/cl/claude-desktop/update.sh   |  32 +++
 2 files changed, 302 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-desktop/package.nix
 create mode 100755 pkgs/by-name/cl/claude-desktop/update.sh

diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
new file mode 100644
index 000000000000..c9bdb0d5aa05
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -0,0 +1,270 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  asar,
+  autoPatchelfHook,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-core,
+  bash,
+  cairo,
+  claude-code,
+  cups,
+  dbus,
+  expat,
+  gjs,
+  glib,
+  gtk3,
+  krb5,
+  libcap_ng,
+  libdbusmenu,
+  libGL,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libseccomp,
+  libsecret,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  openssh,
+  OVMF,
+  pango,
+  pciutils,
+  pipewire,
+  procps,
+  python3,
+  qemu_kvm,
+  speechd-minimal,
+  systemd,
+  uv,
+  virtiofsd,
+  vulkan-loader,
+  xdg-utils,
+  # Deprecated, local Cowork tasks started before October 2026 run in a QEMU/KVM VM
+  withLocalCowork ? false,
+  # Libraries made available to the prebuilt PyPI packages of Python extensions
+  pythonExtensionLibraries ? [ ],
+  commandLineArgs ? "",
+}:
+
+let
+  sources = {
+    x86_64-linux = {
+      arch = "amd64";
+      hash = "sha256-/ICku73BrZgpDxlpYZMhtU+vGdMJ29HsSZbxfVKPRkw=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-RFAuogakQT4+DG0OvrOe+WXVwTtCTjmyh2Fb3tCO+VY=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  qemu = "${qemu_kvm}/bin/qemu-system-${stdenv.hostPlatform.qemuArch}";
+
+  # Helpers that app.asar spawns by absolute FHS path
+  hostHelpers = {
+    "/bin/bash" = lib.getExe bash;
+    "/bin/ps" = lib.getExe' procps "ps";
+    "/usr/bin/pgrep" = lib.getExe' procps "pgrep";
+    "/usr/bin/busctl" = lib.getExe' systemd "busctl";
+    "/usr/bin/secret-tool" = lib.getExe' libsecret "secret-tool";
+    "/usr/bin/ssh" = lib.getExe' openssh "ssh";
+  }
+  // lib.optionalAttrs withLocalCowork {
+    "/usr/bin/qemu-system-x86_64" = qemu;
+    "/usr/bin/qemu-system-aarch64" = qemu;
+    # The variables template is found by replacing CODE with VARS in the path
+    "/usr/share/OVMF/OVMF_CODE_4M.fd" = OVMF.firmware;
+    "/usr/share/OVMF/OVMF_CODE.fd" = OVMF.firmware;
+    "/usr/share/AAVMF/AAVMF_CODE.fd" = OVMF.firmware;
+    "/usr/libexec/virtiofsd" = lib.getExe virtiofsd;
+    "/usr/bin/virtiofsd" = lib.getExe virtiofsd;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "claude-desktop";
+  version = "19.39161.1";
+
+  src = fetchurl {
+    url = "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_${finalAttrs.version}_${source.arch}.deb";
+    inherit (source) hash;
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    asar
+    autoPatchelfHook
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libcap_ng
+    libgbm
+    libseccomp
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    pipewire
+    (lib.getLib stdenv.cc.cc)
+    systemd
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    krb5
+    libdbusmenu
+    libGL
+    libnotify
+    libpulseaudio
+    libsecret
+    pciutils
+    pipewire
+    speechd-minimal
+  ];
+
+  # dlopen'd by claude-native-binding.node, which runtimeDependencies does not reach
+  appendRunpaths = [ "${lib.getLib libpulseaudio}/lib" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+  # The upstream binaries are already stripped
+  dontStrip = true;
+  dontWrapGApps = true;
+
+  postPatch = ''
+    asar extract usr/lib/claude-desktop/resources/app.asar app
+
+    replaceInApp() {
+      local files f
+      mapfile -t files < <(grep -rlF --include='*.js' -e "$1" app || true)
+      if [[ ''${#files[@]} -eq 0 ]]; then
+        echo "error: '$1' not found in app.asar" >&2
+        exit 1
+      fi
+      for f in "''${files[@]}"; do
+        substituteInPlace "$f" --replace-fail "$1" "$2"
+        # Drop the now stale V8 code cache
+        rm -f "app/compile-cache/$(basename "$f")".*.jsc
+      done
+    }
+
+    ${lib.concatStrings (
+      lib.mapAttrsToList (from: to: ''
+        replaceInApp '"${from}"' '"${to}"'
+      '') hostHelpers
+    )}
+
+    # Use claude-code from nixpkgs instead of downloading it, also disables its auto-updater
+    replaceInApp 'this.localBinaryPath=null,' 'this.localBinaryPath="${lib.getExe claude-code}",'
+
+    # Use the uv wrapper below instead of one found in PATH or downloaded
+    replaceInApp \
+      '[UV Discovery] Searching for system UV installation...");' \
+      "[UV Discovery] Searching for system UV installation...\");return\"$out/libexec/claude-desktop/uv\";"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -a usr/lib/claude-desktop $out/lib/
+    cp -a usr/share $out/
+    rm -r $out/share/lintian
+
+    # Repack the patched app, leaving out of the archive the same files as upstream
+    resources=$out/lib/claude-desktop/resources
+    upstreamUnpacked=usr/lib/claude-desktop/resources/app.asar.unpacked
+    rm -r $resources/app.asar $resources/app.asar.unpacked
+    unpack=$(find $upstreamUnpacked -type f -printf "$PWD/app/%P\n" | paste -sd,)
+    asar pack "$PWD/app" $resources/app.asar --unpack "{$unpack,}"
+    diff -r $upstreamUnpacked $resources/app.asar.unpacked
+    rm -r $resources/app.asar.unpacked
+    cp -a $upstreamUnpacked $resources/
+
+    # Use the nixpkgs Vulkan loader so that the drivers of the host are found
+    ln -sf ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 $out/lib/claude-desktop/libvulkan.so.1
+
+    install -Dm644 $resources/linux-mime/com.anthropic.Claude.xml \
+      -t $out/share/mime/packages
+    install -Dm644 $resources/gnome-search-provider/com.anthropic.Claude.search-provider.ini \
+      -t $out/share/gnome-shell/search-providers
+    install -Dm644 $resources/gnome-search-provider/com.anthropic.Claude.SearchProvider.service \
+      -t $out/share/dbus-1/services
+    substituteInPlace $out/share/dbus-1/services/com.anthropic.Claude.SearchProvider.service \
+      --replace-fail /usr/bin/gjs ${lib.getExe gjs} \
+      --replace-fail /usr/lib/claude-desktop $out/lib/claude-desktop
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeShellWrapper $out/lib/claude-desktop/claude-desktop $out/bin/claude-desktop \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
+
+    # The Python that uv downloads by default does not run on NixOS
+    makeShellWrapper ${lib.getExe uv} $out/libexec/claude-desktop/uv \
+      --set UV_PYTHON_DOWNLOADS never \
+      --set UV_PYTHON ${python3.interpreter} \
+      ${lib.optionalString (
+        pythonExtensionLibraries != [ ]
+      ) "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath pythonExtensionLibraries}"}
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Desktop application for Claude.ai";
+    longDescription = ''
+      Desktop application for Claude.ai, with Claude Code and Cowork.
+
+      Python extensions run on the Python interpreter from nixpkgs. Their
+      dependencies come from PyPI as prebuilt binaries, and the rare ones that
+      need shared libraries can be given them with
+      `claude-desktop.override { pythonExtensionLibraries = [ zlib ]; }`.
+    '';
+    homepage = "https://claude.ai/download";
+    downloadPage = "https://downloads.claude.ai/claude-desktop/apt/stable";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ brudel ];
+    platforms = lib.attrNames sources;
+    mainProgram = "claude-desktop";
+  };
+})
diff --git a/pkgs/by-name/cl/claude-desktop/update.sh b/pkgs/by-name/cl/claude-desktop/update.sh
new file mode 100755
index 000000000000..1acbee9c8ba9
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl coreutils gawk nix common-updater-scripts
+
+set -euo pipefail
+
+latest() {
+  curl -fsSL "https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-$1/Packages" \
+    | awk '
+        /^Package: / { pkg = ($2 == "claude-desktop") }
+        pkg && /^Version: / { v = $2 }
+        pkg && /^SHA256: / { print v, $2 }
+      ' \
+    | sort -V \
+    | tail -n1
+}
+
+read -r version amd64Hash < <(latest amd64)
+read -r arm64Version arm64Hash < <(latest arm64)
+
+if [[ "$version" != "$arm64Version" ]]; then
+  echo "amd64 ($version) and arm64 ($arm64Version) versions differ, not updating" >&2
+  exit 1
+fi
+
+sri() {
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$1"
+}
+
+update-source-version claude-desktop "$version" "$(sri "$amd64Hash")" \
+  --system=x86_64-linux --ignore-same-version
+update-source-version claude-desktop "$version" "$(sri "$arm64Hash")" \
+  --system=aarch64-linux --ignore-same-version
