From: "0xf4z" <0xf4z@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] floci-cli: init at 1.1.3
Date: Tue, 22 Dec 2026 07:32:19 +0000
Message-ID: <605891.patch.127b0831a28f@nixpkgs.nixlore.dev>
In-Reply-To: <605891@nixpkgs.nixlore.dev>
References: <605891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605891/commits/127b0831a28f25b248379564f9f2c936a6e9efb3
X-GitHub-Login: 0xf4z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/floci-cli/package.nix | 109 ++++++++++++++++++++++++++
 pkgs/by-name/fl/floci-cli/update.sh   |  30 +++++++
 2 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/fl/floci-cli/package.nix
 create mode 100755 pkgs/by-name/fl/floci-cli/update.sh

diff --git a/pkgs/by-name/fl/floci-cli/package.nix b/pkgs/by-name/fl/floci-cli/package.nix
new file mode 100644
index 000000000000..83f4f9b0d51c
--- /dev/null
+++ b/pkgs/by-name/fl/floci-cli/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenvNoCC,
+  autoPatchelfHook,
+  fetchurl,
+  installShellFiles,
+  zlib,
+}:
+let
+  version = "1.1.3";
+  inherit (stdenvNoCC.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}.";
+
+  plat =
+    {
+      aarch64-linux = "linux-arm64-baseline";
+      x86_64-linux = "linux-amd64";
+      aarch64-darwin = "darwin-arm64";
+    }
+    .${system} or throwSystem;
+
+  hash =
+    {
+      aarch64-linux = "sha256-dzrg7WaqU/f8GAcxa48T7jGqDCJk6u7xZrqXCe/8Bsk=";
+      x86_64-linux = "sha256-J+XpYjXgQ5Pu9fUJzzYmDyxUoWseIUvRoTGOQU068sQ=";
+      aarch64-darwin = "sha256-kbdhmL6szOI1mfOA3/TWUZJPeM8m/ajo/TWPlHmhS3w=";
+    }
+    .${system} or throwSystem;
+in
+stdenvNoCC.mkDerivation {
+  pname = "floci-cli";
+  inherit version;
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/floci-io/floci-cli/releases/download/${version}/floci-${plat}";
+    inherit hash;
+  };
+
+  nativeBuildInputs =
+    if stdenvNoCC.hostPlatform.isLinux then
+      [
+        installShellFiles
+        autoPatchelfHook
+      ]
+    else
+      [
+        installShellFiles
+      ];
+
+  buildInputs = if stdenvNoCC.hostPlatform.isLinux then [ zlib ] else [ ];
+
+  strictDeps = true;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = stdenvNoCC.hostPlatform.isDarwin;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 $src $out/bin/floci
+
+    runHook postInstall
+  '';
+
+  postFixup =
+    if stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform then
+      (if stdenvNoCC.hostPlatform.isLinux then ''autoPatchelf "$out/bin/floci"'' else "")
+      + ''
+
+        installShellCompletion --cmd floci \
+          --bash <($out/bin/floci completion bash) \
+          --zsh <($out/bin/floci completion zsh)
+      ''
+    else
+      "";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/floci version | grep -q "${version}"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Official CLI for the Floci local cloud emulators";
+    homepage = "https://github.com/floci-io/floci-cli";
+    changelog = "https://github.com/floci-io/floci-cli/releases/tag/${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      _0xf4z
+    ];
+    mainProgram = "floci";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/by-name/fl/floci-cli/update.sh b/pkgs/by-name/fl/floci-cli/update.sh
new file mode 100755
index 000000000000..15db72b20481
--- /dev/null
+++ b/pkgs/by-name/fl/floci-cli/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils gnused ripgrep
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+fetch_plat() {
+  local VER="$1"
+  local PLAT="$2"
+  local URL="https://github.com/floci-io/floci-cli/releases/download/${VER}/floci-${PLAT}"
+  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$URL")"
+}
+
+replace_hash() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+VER=$(list-git-tags --url=https://github.com/floci-io/floci-cli | rg '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -n 1)
+
+sed -i "s/version = \".*\"/version = \"$VER\"/" "$NIX_DRV"
+
+replace_hash "x86_64-linux"   "$(fetch_plat "$VER" "linux-amd64")"
+replace_hash "aarch64-linux"  "$(fetch_plat "$VER" "linux-arm64-baseline")"
+replace_hash "aarch64-darwin" "$(fetch_plat "$VER" "darwin-arm64")"
