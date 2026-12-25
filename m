From: "dhash" <me@dha.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomad-bin: init at 2.1.1
Date: Fri, 25 Dec 2026 11:14:52 +0000
Message-ID: <607185.patch.58c9a28f82bf@nixpkgs.nixlore.dev>
In-Reply-To: <607185@nixpkgs.nixlore.dev>
References: <607185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607185/commits/58c9a28f82bfbf452950b497768972edfebf40ce
X-GitHub-Login: DhashS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ECA (anthropic/claude-opus-5-5)
---
 pkgs/by-name/no/nomad-bin/package.nix   | 67 +++++++++++++++++++++++++
 pkgs/by-name/no/nomad-bin/update-bin.sh | 32 ++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/no/nomad-bin/package.nix
 create mode 100755 pkgs/by-name/no/nomad-bin/update-bin.sh

diff --git a/pkgs/by-name/no/nomad-bin/package.nix b/pkgs/by-name/no/nomad-bin/package.nix
new file mode 100644
index 000000000000..62c751adf7cf
--- /dev/null
+++ b/pkgs/by-name/no/nomad-bin/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nomad-bin";
+  version = "2.1.1";
+
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "linux_amd64";
+        aarch64-linux = "linux_arm64";
+        aarch64-darwin = "darwin_arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-CNi2h9+hSwQ71KK7S2KbCcqAYbfTzoGJQu3O2O/ZrH4=";
+        aarch64-linux = "sha256-5CL+zrihMHDNR2J9xShPB5Db80jIUbFHTEicF90tBQ8=";
+        aarch64-darwin = "sha256-0vqH04EkH6b2X7WQzhX1GmR74aAli7WIthL7FcOVChQ=";
+      };
+    in
+    fetchzip {
+      url = "https://releases.hashicorp.com/nomad/${finalAttrs.version}/nomad_${finalAttrs.version}_${suffix}.zip";
+      stripRoot = false;
+      inherit hash;
+    };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 nomad $out/bin/nomad
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = ./update-bin.sh;
+
+  meta = {
+    description = "Workload orchestrator, HashiCorp's prebuilt binary";
+    homepage = "https://www.nomadproject.io/";
+    changelog = "https://github.com/hashicorp/nomad/blob/v${finalAttrs.version}/CHANGELOG.md";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [ dhashs ];
+    mainProgram = "nomad";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/no/nomad-bin/update-bin.sh b/pkgs/by-name/no/nomad-bin/update-bin.sh
new file mode 100755
index 000000000000..38b57e28cdc7
--- /dev/null
+++ b/pkgs/by-name/no/nomad-bin/update-bin.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk nix
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find nomad-bin in $ROOT"
+  exit 1
+fi
+
+calc_hash() {
+  local version=$1
+  local arch=$2
+  local url="https://releases.hashicorp.com/nomad/${version}/nomad_${version}_${arch}.zip"
+  local zip_hash
+  zip_hash=$(nix-prefetch-url --unpack "$url")
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$zip_hash"
+}
+
+replace_hash() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+NOMAD_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/hashicorp/nomad/releases/latest | awk -F'/' '{print $NF}' | sed 's/^v//')
+
+sed -i "s/version = \".*\"/version = \"$NOMAD_VER\"/" "$NIX_DRV"
+
+replace_hash "x86_64-linux" "$(calc_hash "$NOMAD_VER" linux_amd64)"
+replace_hash "aarch64-linux" "$(calc_hash "$NOMAD_VER" linux_arm64)"
+replace_hash "aarch64-darwin" "$(calc_hash "$NOMAD_VER" darwin_arm64)"
