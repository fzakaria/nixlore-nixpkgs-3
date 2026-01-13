From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eca: init at 0.173.1
Date: Tue, 13 Jan 2026 00:50:18 +0000
Message-ID: <479537.patch.c4b821176adf@nixpkgs.nixlore.dev>
In-Reply-To: <479537@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537/commits/c4b821176adf8de27d6b88cf17609b672cd5538e
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eca/package.nix | 67 +++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ec/eca/package.nix

diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
new file mode 100644
index 000000000000..a13e55be5d63
--- /dev/null
+++ b/pkgs/by-name/ec/eca/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildGraalvmNativeImage,
+  fetchurl,
+  fetchFromGitHub,
+  writeScript,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  testers,
+}:
+
+buildGraalvmNativeImage (finalAttrs: {
+  pname = "eca";
+  version = "0.173.1";
+
+  src = fetchurl {
+    url = "https://github.com/editor-code-assistant/eca/releases/download/${finalAttrs.version}/eca.jar";
+    hash = "sha256-7MN6wrw0ptcorN9HE8voKDEuovh6ygqvI4C6SaGM+DE=";
+  };
+
+  extraNativeImageBuildArgs = [
+    # These build args mirror the build.clj upstream
+    # ref: https://github.com/editor-code-assistant/eca/blob/0.93.2/build.clj#L84-L86
+    "--no-fallback"
+    "--native-image-info"
+    "--features=clj_easy.graal_build_time.InitClojureClasses"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+
+  passthru.updateScript = writeScript "update-eca" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts gnused jq
+
+    set -eu -o pipefail
+
+    old_version="$(nix-instantiate --strict --json --eval -A eca.version | jq -r .)"
+    latest_version="$(curl -s https://api.github.com/repos/editor-code-assistant/eca/releases/latest | jq -r .tag_name)"
+
+    if [[ $latest_version == $old_version ]]; then
+      echo "Already at latest version $old_version"
+      exit 0
+    fi
+
+    old_jar_hash="$(nix-instantiate --strict --json --eval -A eca.jar.drvAttrs.outputHash | jq -r .)"
+
+    curl -o eca.jar -sL "https://github.com/editor-code-assistant/eca/releases/download/$latest_version/eca.jar"
+    new_jar_hash="$(nix-hash --flat --type sha256 eca.jar | xargs -n1 nix --extra-experimental-features nix-command hash convert --hash-algo sha256)"
+
+    rm -f eca.jar
+
+    update-source-version eca "$latest_version" "$new_jar_hash"
+  '';
+
+  meta = {
+    description = "AI pair programming capabilities agnostic of editor";
+    homepage = "https://eca.dev";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ crimeminister ];
+    platforms = lib.platforms.unix;
+    mainProgram = "eca";
+  };
+})
