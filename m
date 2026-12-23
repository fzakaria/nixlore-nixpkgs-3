From: "yeetologist" <71173561+yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghelper: init at 1.0.103
Date: Wed, 23 Dec 2026 17:14:24 +0000
Message-ID: <606544.patch.c48420714cc6@nixpkgs.nixlore.dev>
In-Reply-To: <606544@nixpkgs.nixlore.dev>
References: <606544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606544/commits/c48420714cc627510efa36e21f56a5781919014f
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghelper/deps.json   | 252 ++++++++++++++++++++++++++++
 pkgs/by-name/gh/ghelper/package.nix | 192 +++++++++++++++++++++
 2 files changed, 444 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghelper/deps.json
 create mode 100644 pkgs/by-name/gh/ghelper/package.nix

diff --git a/pkgs/by-name/gh/ghelper/deps.json b/pkgs/by-name/gh/ghelper/deps.json
new file mode 100644
index 000000000000..578b07582f11
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/deps.json
@@ -0,0 +1,252 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "12.2.0",
+    "hash": "sha256-lvoCi2MdH8n2STO+LBmV/wwkB93/0OEVq053YNmzd78="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "12.2.0",
+    "hash": "sha256-OBgFy6J/8X/QYy+PEuNihgHL52lvYUzCvorwQzv39/w="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "12.2.0",
+    "hash": "sha256-JKgxv+VZXxUrvOAdSQvSdNwXVN+ejFionNEM4o6WCzI="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.2.0",
+    "hash": "sha256-HqjxYgR8zHIi5zRZ29uvSTx0On1rA0fR3wcVHD+WwRg="
+  },
+  {
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.2.0",
+    "hash": "sha256-57vmnYI8yBBXSuaW/wDO5bIigQnoaF8yYnQzeDx5cPo="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "12.2.0",
+    "hash": "sha256-zejf97A3CvGafzIyx7o+CFSHuXepfblS/zLft0JZyP4="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.2.0",
+    "hash": "sha256-dRVzI6VPugeUdNSqxw4Z8WL5xgIOpnPkT9enxoryL1M="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "12.2.0",
+    "hash": "sha256-lQQyD67iyzhO2b14Kd8mbi7aFfdda39BfJDNQKVKMIo="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "12.2.0",
+    "hash": "sha256-9PLXVUujxFhY06XXzh47zRv1ggpHWYO5tS8vzxHDqhU="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "12.2.0",
+    "hash": "sha256-mlN6pW4Sozt5TY2Q6sLiZbilUOipbbFHNwqOWeA13Ak="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "12.2.0",
+    "hash": "sha256-1PXqD3f/eiseXiXMQlBS3HB4LEz/YrKXBqtP2j1HufQ="
+  },
+  {
+    "pname": "ExCSS",
+    "version": "4.3.1",
+    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "14.2.0",
+    "hash": "sha256-cEkZAAu4L+brtdCtvKYRP6hTt10boEtfAwZBbJsiAww="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "14.2.0",
+    "hash": "sha256-fBG1Zump6wSqMkThfcd3pU7T5EL6zoZy9ZZolqhMWME="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "14.2.0",
+    "hash": "sha256-IpegqPf0off+ZVcc+Z8bhnjnwuyEB6XYNtUI0jFO00I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "14.2.0",
+    "hash": "sha256-wj5Q6O56SZWo/oVFrQDssT3//6oXgX0xrDIdTmf5POM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
+  },
+  {
+    "pname": "HidSharpCore",
+    "version": "1.3.0",
+    "hash": "sha256-MhNwqDoAM2o7OkAV/MtJJKW++xI4q+uLheJdYIAk5Ls="
+  },
+  {
+    "pname": "LiveChartsCore",
+    "version": "2.2.0",
+    "hash": "sha256-G1tPIkZWvQfK324SoBDgaAeDuqnfrGKcSr86Ntewm/E="
+  },
+  {
+    "pname": "LiveChartsCore.SkiaSharpView",
+    "version": "2.2.0",
+    "hash": "sha256-8Uo7F7XDTUbicb4F3IAShcvpoexn2FqlvfmQ1kWa+s8="
+  },
+  {
+    "pname": "LiveChartsCore.SkiaSharpView.Avalonia",
+    "version": "2.2.0",
+    "hash": "sha256-M29pdvq6TVUzFY5cYuoHPEH1439DkqDLBJ0NcyUas/A="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
+  },
+  {
+    "pname": "ShimSkiaSharp",
+    "version": "5.2.3",
+    "hash": "sha256-ByxOSD1i8uqeHu/yBl9g12Hx2HBeDVm3Yrce96b5+lg="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.148.0",
+    "hash": "sha256-HbeLR5Nc3tBtOoZBSUPXFLrEsznJIj0WiGDu71mD68c="
+  },
+  {
+    "pname": "SkiaSharp.HarfBuzz",
+    "version": "2.88.9",
+    "hash": "sha256-JH8Jr25eftPfq0BztamvxfDcAZtnx/jLRj5DGCS5/G8="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "4.148.0",
+    "hash": "sha256-HXm+t5/1Wd16MZaYPJlMjzUkHhhJHid2mwD7MPfWbTs="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.148.0",
+    "hash": "sha256-2IGAz4c3xV4cHw6H7kK4wWs9PELAnGmqtTRYxbLFTDA="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.148.0",
+    "hash": "sha256-vy7F1FR44BqybBGx/GHw7kjIKpwuwl7BBUaCrtEz/0c="
+  },
+  {
+    "pname": "Svg.Animation",
+    "version": "5.2.3",
+    "hash": "sha256-dNPVKZfoGltIGB0/FjJb7R9gjIMIoZH+JyK7qrBdk3s="
+  },
+  {
+    "pname": "Svg.Controls.Skia.Avalonia",
+    "version": "12.0.0.17",
+    "hash": "sha256-yBjI9GO6UpYNRLs1lIRAA981iP3ozgKOi0tO7dxpWVM="
+  },
+  {
+    "pname": "Svg.Custom",
+    "version": "5.2.3",
+    "hash": "sha256-fbcYHwIGagcAkrf2c2l1YX+Q0Un/lOSg9S3yoegQowc="
+  },
+  {
+    "pname": "Svg.Model",
+    "version": "5.2.3",
+    "hash": "sha256-YSZVS1/IO+ek/VKuIZ39DqEZsJMHZEDWN4WbuC+VfKU="
+  },
+  {
+    "pname": "Svg.SceneGraph",
+    "version": "5.2.3",
+    "hash": "sha256-0g3/jeSZpN1JQapVCQuCmwQVBk5oB/zvqFG5GQkZpu4="
+  },
+  {
+    "pname": "Svg.Skia",
+    "version": "5.2.3",
+    "hash": "sha256-0lV4e3V/HeMzr/YCeVbvn7xzrsPrgJNJxOraUBnq0aI="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
+  }
+]
diff --git a/pkgs/by-name/gh/ghelper/package.nix b/pkgs/by-name/gh/ghelper/package.nix
new file mode 100644
index 000000000000..7f90a4c6ee48
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/package.nix
@@ -0,0 +1,192 @@
+{
+  lib,
+  stdenv,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  addDriverRunpath,
+  clang,
+  coreutils,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  glib,
+  icu,
+  libbpf,
+  libglvnd,
+  libice,
+  libsm,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  nix-update-script,
+  openssl,
+  pipewire,
+  pkg-config,
+  runtimeShell,
+  ryzenadj,
+  wayland,
+  wlr-randr,
+  zlib,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "ghelper";
+  version = "1.0.103";
+
+  src = fetchFromGitHub {
+    owner = "utajum";
+    repo = "g-helper-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FD2Z56A6xSjlDGxfvSH4XXLtusOBCtz7MSZdDScayvo=";
+  };
+
+  projectFile = "src/GHelper.Linux.csproj";
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = null;
+
+  runtimeId = "linux-x64";
+  strictDeps = true;
+  __structuredAttrs = true;
+  selfContainedBuild = true;
+  executables = [ "ghelper" ];
+  dotnetFlags = [ "-p:Version=${finalAttrs.version}" ];
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    clang
+    pkg-config
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    fontconfig
+    icu
+    openssl
+    pipewire
+    zlib
+  ];
+
+  runtimeDeps = [
+    (lib.getLib stdenv.cc.cc)
+    dbus
+    expat
+    fontconfig
+    freetype
+    glib
+    icu
+    libglvnd
+    libice
+    libsm
+    libx11
+    libxcb
+    libxcursor
+    libxext
+    libxfixes
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxrender
+    openssl
+    pipewire
+    wayland
+    zlib
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ryzenadj ])
+  ];
+
+  preBuild = ''
+    substituteInPlace install/90-ghelper.rules \
+      --replace-fail "/bin/chmod" "${lib.getExe' coreutils "chmod"}" \
+      --replace-fail "/bin/sh" "${runtimeShell}" \
+      --replace-fail "VERSION_PLACEHOLDER" "${finalAttrs.version}"
+
+    # Build PipeWire audio helper (rnnoise + DSP chain)
+    make -C audio-helper -j"$NIX_BUILD_CORES"
+    mkdir -p build/embedded
+    cp audio-helper/ghelper-audio build/embedded/ghelper-audio
+
+    # Use nixpkgs wlr-randr instead of compiling the vendored copy
+    cp ${lib.getExe wlr-randr} vendor/wlr-randr/wlr-randr
+
+    # Build privileged GPU helper with embedded eBPF filter
+    (
+      cd vendor/gpu-helper
+      ${lib.getExe' clang.cc "clang"} -O2 -g -Wall -target bpf -D__TARGET_ARCH_x86 \
+        -c bpf/ghelper_gpublock.bpf.c -o bpf/ghelper_gpublock.bpf.o
+      {
+        printf 'unsigned char gh_bpf_obj[] = {\n'
+        od -An -tx1 -v bpf/ghelper_gpublock.bpf.o \
+          | awk '{for(i=1;i<=NF;i++) printf "0x%s,", $i; print ""}'
+        printf '};\nunsigned int gh_bpf_obj_len = %s;\n' \
+          "$(stat -c%s bpf/ghelper_gpublock.bpf.o)"
+      } > bpf_blob.h
+      cc -O2 -Wall -Wno-unused-result -DNDEBUG -DGH_HAVE_BPF_BLOB \
+        -o gpu-helper gpu-helper.c \
+        process_ops.c nvidia_ops.c pci_ops.c wmi_ops.c ec_ops.c msr_ops.c \
+        lenovo_ops.c bpf_ops.c lsm_ops.c \
+        -ldl
+    )
+  '';
+
+  postInstall = ''
+    rm -f $out/lib/ghelper/ghelper.dbg
+
+    # Place native SkiaSharp/HarfBuzzSharp libraries alongside the binary so
+    # NativeLibExtractor loads them from the exe directory.
+    for lib_spec in \
+        "libSkiaSharp.so:skiasharp.nativeassets.linux" \
+        "libHarfBuzzSharp.so:harfbuzzsharp.nativeassets.linux"; do
+      lib_name="''${lib_spec%%:*}"
+      pkg_name="''${lib_spec##*:}"
+      so_path=$(find -L "$NUGET_PACKAGES" "$NUGET_FALLBACK_PACKAGES" \
+                -path "*/$pkg_name/*/runtimes/linux-x64/native/$lib_name" 2>/dev/null \
+                | sort -V | tail -1)
+      if [ -z "$so_path" ]; then
+        echo "ERROR: $lib_name not found in restored NuGet packages" >&2
+        exit 1
+      fi
+      install -m755 "$so_path" "$out/lib/ghelper/$lib_name"
+    done
+
+    install -Dm755 vendor/gpu-helper/gpu-helper $out/bin/gpu-helper
+    install -Dm755 install/gpu-block-helper.sh $out/bin/gpu-block-helper.sh
+    install -Dm755 install/ghelper-gpu-boot.sh $out/bin/ghelper-gpu-boot.sh
+    install -Dm644 install/90-ghelper.rules $out/lib/udev/rules.d/90-ghelper.rules
+    install -Dm644 install/ghelper.desktop $out/share/applications/ghelper.desktop
+    install -Dm644 install/ghelper.png $out/share/icons/hicolor/256x256/apps/ghelper.png
+  '';
+
+  postFixup = ''
+    addDriverRunpath $out/bin/gpu-helper
+    patchelf --add-rpath ${lib.makeLibraryPath [ libbpf ]} $out/bin/gpu-helper
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ASUS/Lenovo laptop control utility for Linux";
+    homepage = "https://github.com/utajum/g-helper-linux";
+    changelog = "https://github.com/utajum/g-helper-linux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yeetologist ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ghelper";
+  };
+})
