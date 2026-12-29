From: "mattkang" <2027430+mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: 15.3.rel2 -> 16.2.rel1
Date: Tue, 29 Dec 2026 02:36:16 +0000
Message-ID: <608782.patch.2020f7126d89@nixpkgs.nixlore.dev>
In-Reply-To: <608782@nixpkgs.nixlore.dev>
References: <608782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608782/commits/2020f7126d89e37c4071a57d9a4053720b68c06d
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.arm.com/tooling/gnu-toolchains-for-arm/-/blob/releases/16.2.rel1/release_notes.md
Assisted-by: Antigravity with Gemini 4 (Google)
---
 .../gc/gcc-arm-embedded-16/package.nix        | 99 +++++++++++++++++++
 pkgs/by-name/gc/gcc-arm-embedded-16/update.sh | 44 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 144 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gc/gcc-arm-embedded-16/package.nix
 create mode 100755 pkgs/by-name/gc/gcc-arm-embedded-16/update.sh

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-16/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-16/package.nix
new file mode 100644
index 000000000000..8f327f54e9ea
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-16/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bashNonInteractive,
+  ncurses6,
+  libxcrypt-legacy,
+  xz,
+  zstd,
+}:
+
+let
+  platform =
+    {
+      aarch64-darwin = "darwin-arm64";
+      aarch64-linux = "aarch64";
+      x86_64-linux = "x86_64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gcc-arm-embedded";
+  version = "16.2.rel1";
+
+  src = fetchurl {
+    url = "https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages/generic/gnu-toolchain/${finalAttrs.version}/arm-gnu-toolchain-${finalAttrs.version}-${platform}-arm-none-eabi.tar.xz";
+    # hashes obtained from location ${url}.sha256asc
+    sha256 =
+      {
+        aarch64-darwin = "1660cffd8c92f8d57b3f04149c80604a3b5825c7cefa998f2f346a4d599ed29a";
+        aarch64-linux = "c31a799867bd47b532e24d3d330ca12f61799343e1140a0ab522f03847cc30e2";
+        x86_64-linux = "1d5335acd8f4174f7bade99840a136b6996e5c6156147d41356939dc4d13c2d2";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the gdb-add-index, gstack and install-tools scripts
+  buildInputs = [ bashNonInteractive ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r * $out
+    # these binaries require ancient Python 3.8 not available in Nixpkgs
+    rm $out/bin/{arm-none-eabi-gdb-py,arm-none-eabi-gdb-add-index-py} || :
+  '';
+
+  # Set RPATH before the interpreter to work around a patchelf bug:
+  # https://github.com/NixOS/patchelf/issues/674
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-rpath ${
+        lib.makeLibraryPath [
+          "$out"
+          stdenv.cc.cc
+          ncurses6
+          libxcrypt-legacy
+          xz
+          zstd
+        ]
+      } "$f" || true
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+    done
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors";
+    homepage = "https://developer.arm.com/open-source/gnu-toolchain/gnu-rm";
+    license = with lib.licenses; [
+      bsd2
+      gpl2
+      gpl3
+      lgpl21
+      lgpl3
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      prusnak
+      prtzl
+      ryand56
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-16/update.sh b/pkgs/by-name/gc/gcc-arm-embedded-16/update.sh
new file mode 100755
index 000000000000..c574956cb52a
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-16/update.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq coreutils common-updater-scripts
+
+set -euo pipefail
+
+package=gcc-arm-embedded-16
+currentVersion=$(nix-instantiate --eval --strict --json -A "$package.version" | jq -r .)
+version=$(
+  curl --fail --silent --show-error --location \
+    'https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages?package_type=generic&package_name=gnu-toolchain&order_by=created_at&sort=desc&per_page=100' \
+    | jq -r --arg major "${currentVersion%%.*}" \
+      '.[] | select(.name == "gnu-toolchain") | .version | select(test("^" + $major + "\\.[0-9]+\\.rel[0-9]+$"))' \
+    | sort -V | tail -n 1
+)
+
+if [[ -z "$version" ]]; then
+  echo "Could not find a release for $package" >&2
+  exit 1
+fi
+
+systems=(aarch64-darwin aarch64-linux x86_64-linux)
+hashes=()
+
+# Fetch all checksums before changing the version or any platform's hash.
+for system in "${systems[@]}"; do
+  url=$(nix-instantiate --eval --strict --json --system "$system" \
+    -E "with import ./. {}; ($package.overrideAttrs {
+      version = \"$version\";
+      __intentionallyOverridingVersion = true;
+    }).src.url" | jq -r .)
+  checksum=$(curl --fail --silent --show-error --location "$url.sha256asc")
+  read -r hash _ <<< "$checksum"
+  if [[ ! "$hash" =~ ^[[:xdigit:]]{64}$ ]]; then
+    echo "Invalid SHA-256 checksum for $system" >&2
+    exit 1
+  fi
+  hashes+=("$hash")
+done
+
+# Also refresh hashes when the version already matches, to repair partial updates.
+for i in "${!systems[@]}"; do
+  update-source-version "$package" "$version" "${hashes[$i]}" \
+    --system="${systems[$i]}" --ignore-same-version
+done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34aa145d8d68..5a1feb5329e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3231,7 +3231,7 @@ with pkgs;
 
   ghdl-llvm-jit = ghdl.override { backend = "llvm-jit"; };
 
-  gcc-arm-embedded = gcc-arm-embedded-15;
+  gcc-arm-embedded = gcc-arm-embedded-16;
 
   # Haskell and GHC
 
