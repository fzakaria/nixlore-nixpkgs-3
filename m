From: "dhash" <me@dha.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul-bin: init at 2.1.1
Date: Fri, 25 Dec 2026 11:17:08 +0000
Message-ID: <607188.patch.a7b1e49f752f@nixpkgs.nixlore.dev>
In-Reply-To: <607188@nixpkgs.nixlore.dev>
References: <607188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607188/commits/a7b1e49f752fd85da8313bd0a856943a05992754
X-GitHub-Login: DhashS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ECA (anthropic/claude-opus-5-5)
---
 pkgs/by-name/co/consul-bin/package.nix   | 66 ++++++++++++++++++++++++
 pkgs/by-name/co/consul-bin/update-bin.sh | 24 +++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/co/consul-bin/package.nix
 create mode 100755 pkgs/by-name/co/consul-bin/update-bin.sh

diff --git a/pkgs/by-name/co/consul-bin/package.nix b/pkgs/by-name/co/consul-bin/package.nix
new file mode 100644
index 000000000000..73f653b37664
--- /dev/null
+++ b/pkgs/by-name/co/consul-bin/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "consul-bin";
+  version = "2.1.1";
+
+  src =
+    let
+      inherit (stdenvNoCC.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "linux_amd64";
+        aarch64-linux = "linux_arm64";
+        i686-linux = "linux_386";
+        aarch64-darwin = "darwin_arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-LG/VJPA2F5Y0g73Ywp1l5n5wmeuEx04RLURZbrKrfSE=";
+        aarch64-linux = "sha256-fqCh03f4DLJxInAyucubwSsJErtt538axzdYSdzpiDo=";
+        i686-linux = "sha256-wYgphJusADGmxaN+V8DXGRl3bRNYcQfmHE+maSdsXNg=";
+        aarch64-darwin = "sha256-hPKSm1mBSZsrQBQJwexEvqE1AFaNFVoimFPc9qg8dCc=";
+      };
+    in
+    fetchzip {
+      url = "https://releases.hashicorp.com/consul/${finalAttrs.version}/consul_${finalAttrs.version}_${suffix}.zip";
+      stripRoot = false;
+      inherit hash;
+    };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 consul $out/bin/consul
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
+    description = "Tool for service discovery, monitoring and configuration (HashiCorp's prebuilt binary)";
+    homepage = "https://www.consul.io/";
+    changelog = "https://github.com/hashicorp/consul/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [ dhashs ];
+    mainProgram = "consul";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "i686-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/co/consul-bin/update-bin.sh b/pkgs/by-name/co/consul-bin/update-bin.sh
new file mode 100755
index 000000000000..705a365b4acd
--- /dev/null
+++ b/pkgs/by-name/co/consul-bin/update-bin.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused nix
+
+set -euo pipefail
+
+NIX_DRV="$(dirname "$(readlink -f "$0")")/package.nix"
+
+version=$(curl -fsSL https://api.releases.hashicorp.com/v1/releases/consul/latest | jq -r .version)
+
+calc_hash() {
+  local url="https://releases.hashicorp.com/consul/${version}/consul_${version}_$1.zip"
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+    "$(nix-prefetch-url --unpack "$url")"
+}
+
+replace_hash() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+sed -i "s/version = \".*\"/version = \"$version\"/" "$NIX_DRV"
+replace_hash x86_64-linux "$(calc_hash linux_amd64)"
+replace_hash aarch64-linux "$(calc_hash linux_arm64)"
+replace_hash i686-linux "$(calc_hash linux_386)"
+replace_hash aarch64-darwin "$(calc_hash darwin_arm64)"
