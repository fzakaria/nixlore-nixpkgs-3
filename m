From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scie-pants: init at 0.13.4
Date: Mon, 21 Dec 2026 02:57:36 +0000
Message-ID: <605323.patch.85fadb9ced70@nixpkgs.nixlore.dev>
In-Reply-To: <605323@nixpkgs.nixlore.dev>
References: <605323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605323/commits/85fadb9ced70a173fd5eaca009b468a1cee49500
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/sc/scie-pants/package.nix | 129 +++++++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/sc/scie-pants/package.nix

diff --git a/pkgs/by-name/sc/scie-pants/package.nix b/pkgs/by-name/sc/scie-pants/package.nix
new file mode 100644
index 000000000000..6b2a613abdb5
--- /dev/null
+++ b/pkgs/by-name/sc/scie-pants/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  jq,
+  writeShellApplication,
+  curl,
+  gawk,
+  nix,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "scie-pants";
+  version = "0.13.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  # scie-jump appends a self-extracting payload after the executable; stripping
+  # or patching the binary corrupts it.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$src" "$out/bin/pants"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ jq ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    SCIE=inspect "$out/bin/pants" | jq -e '.scie.lift.name == "scie-pants"' > /dev/null
+    SCIE=list "$out/bin/pants" | grep -Fx "pants" > /dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    sources = {
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/pantsbuild/scie-pants/releases/download/v${finalAttrs.version}/scie-pants-macos-aarch64";
+        hash = "sha256-aHIp5xyqBZp84An1fALbt3laBdBQ4dv6LZM9jsNgDXg=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://github.com/pantsbuild/scie-pants/releases/download/v${finalAttrs.version}/scie-pants-linux-aarch64";
+        hash = "sha256-yydtK+keKfc6NYtDUcUVyIoc4BTorBfE1WV9vGpxTFw=";
+      };
+      x86_64-linux = fetchurl {
+        url = "https://github.com/pantsbuild/scie-pants/releases/download/v${finalAttrs.version}/scie-pants-linux-x86_64";
+        hash = "sha256-Ks24EEZfXBdkwRZoi92EJcza+Y6S+x9U8kVXKUB3KPA=";
+      };
+    };
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-scie-pants";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        gawk
+        jq
+        nix
+      ];
+      text = ''
+        curl_args=(-fsSL -H "Accept: application/vnd.github+json")
+        if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+          curl_args+=(-H "Authorization: Bearer $GITHUB_TOKEN")
+        fi
+
+        new_version="$(
+          curl "''${curl_args[@]}" https://api.github.com/repos/pantsbuild/scie-pants/releases/latest \
+            | jq -r '.tag_name | ltrimstr("v")'
+        )"
+
+        if [[ "$new_version" == "${finalAttrs.version}" ]]; then
+          echo "scie-pants is already up to date ($new_version)"
+          exit 0
+        fi
+
+        declare -A assets=(
+          [aarch64-darwin]="scie-pants-macos-aarch64"
+          [aarch64-linux]="scie-pants-linux-aarch64"
+          [x86_64-linux]="scie-pants-linux-x86_64"
+        )
+
+        for platform in "''${!assets[@]}"; do
+          asset="''${assets[$platform]}"
+          hex="$(
+            curl -fsSL "https://github.com/pantsbuild/scie-pants/releases/download/v''${new_version}/''${asset}.sha256" \
+              | awk '{print $1}'
+          )"
+          sri="$(
+            nix --extra-experimental-features nix-command hash convert \
+              --hash-algo sha256 --from base16 --to sri "$hex"
+          )"
+          update-source-version scie-pants "$new_version" "$sri" \
+            --ignore-same-version --source-key="sources.$platform"
+        done
+      '';
+    });
+  };
+
+  meta = {
+    description = "Launcher for the Pants build system";
+    longDescription = ''
+      scie-pants is the official launcher for the Pants build system. It reads
+      pants.toml and downloads the matching Python distribution and Pants
+      release into $SCIE_BASE (defaulting to $XDG_CACHE_HOME/nce or ~/.cache/nce
+      on Linux, and ~/Library/Caches/nce on macOS) at runtime.
+
+      Note: On NixOS, programs.nix-ld.enable = true is required to execute the
+      downloaded binaries.
+    '';
+    homepage = "https://www.pantsbuild.org/";
+    changelog = "https://github.com/pantsbuild/scie-pants/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mfairley ];
+    mainProgram = "pants";
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
+  };
+})
