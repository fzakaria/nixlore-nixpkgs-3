From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llmman: init at 0.1.890
Date: Sat, 12 Dec 2026 12:47:08 +0000
Message-ID: <601324.patch.fb72f28e187e@nixpkgs.nixlore.dev>
In-Reply-To: <601324@nixpkgs.nixlore.dev>
References: <601324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601324/commits/fb72f28e187e044dd73d2364d4019185b5d67fbd
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ll/llmman/package.nix | 128 +++++++++++++++++++++++++++++
 pkgs/by-name/ll/llmman/update.sh   |  50 +++++++++++
 2 files changed, 178 insertions(+)
 create mode 100644 pkgs/by-name/ll/llmman/package.nix
 create mode 100755 pkgs/by-name/ll/llmman/update.sh

diff --git a/pkgs/by-name/ll/llmman/package.nix b/pkgs/by-name/ll/llmman/package.nix
new file mode 100644
index 000000000000..70f1fa723628
--- /dev/null
+++ b/pkgs/by-name/ll/llmman/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+  buildGoModule,
+  linkFarm,
+  cacert,
+  git,
+  versionCheckHook,
+  pkg-config,
+  aws-lc,
+  zstd,
+  go,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "llmman";
+  version = "0.1.890";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "llmmanorg";
+    repo = "llmman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R4jh+C0urh9+NXEv8+X9eXcV8SzGA2aO8Mxoo9mhjiQ=";
+  };
+
+  cargoHash = "sha256-VlsmBixTYwik1kWWHaASDkya3X4sQxgRBVeiR0qmXYk=";
+
+  goModules =
+    (buildGoModule {
+      pname = "${finalAttrs.pname}-go-shim";
+      inherit (finalAttrs) version src;
+      modRoot = "go-shim";
+      vendorHash = "sha256-1hm4/arA5Z8/PEz3qv7d0FiEwA3Q6XmKbNCpa79uUZs=";
+    }).goModules;
+
+  # Pinned in build.rs's FETCHED_ASSETS
+  manateePng = fetchurl {
+    url = "https://github.com/llmmanorg/llmman/releases/download/docs-assets/llmman-mark.png";
+    hash = "sha256-xgNnEaNJ3I+LK0QFvpCzQrR3289KfZXrfQW0JwKiQdU=";
+  };
+
+  webuiFetched = linkFarm "llmman-webui-fetched" {
+    "manatee.png" = finalAttrs.manateePng;
+  };
+
+  postPatch = ''
+    substituteInPlace build.rs \
+      --replace-fail 'out_dir.join("webui_fetched")' 'PathBuf::from("${finalAttrs.webuiFetched}")'
+
+    # The fake ssh scripts reset PATH to /usr/bin:/bin, which lacks
+    # mktemp/mkfifo in the sandbox; keep the inherited PATH instead.
+    substituteInPlace tests/ssh.rs \
+      --replace-fail '$FAKE_SSH_BIN:/usr/bin:/bin' '$FAKE_SSH_BIN:$PATH'
+
+    # Likewise, the fake docker script can't find sleep in /usr/bin:/bin.
+    substituteInPlace tests/cli.rs \
+      --replace-fail 'pull) sleep 600' "pull) $(type -P sleep) 600"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    go
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  cargoBuildFlags = [
+    "--bin=llmman"
+  ];
+
+  env = {
+    LLMMAN_GIT_DESCRIBE = "890802b";
+    GOFLAGS = "-mod=vendor -trimpath";
+    GOPROXY = "off";
+    GOTOOLCHAIN = "local";
+  };
+
+  preBuild = ''
+    # Do this here instead of postPatch to make sure cargoSetupHook has
+    # already compared Cargo.lock against the vendored copy.
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.1.0"' 'version = "${finalAttrs.version}"'
+    substituteInPlace Cargo.lock \
+      --replace-fail $'name = "llmman"\nversion = "0.1.0"' $'name = "llmman"\nversion = "${finalAttrs.version}"'
+
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH=$TMPDIR/go
+    cp -r --no-preserve=mode ${finalAttrs.goModules} go-shim/vendor
+  '';
+
+  nativeCheckInputs = [
+    cacert
+    git
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  checkFlags = [
+    # require network access
+    "--skip=hf::download::tests::head_metadata_reads_the_intermediate_hop_not_the_final_cdn_response"
+    "--skip=xet_fetch::tests::download_writes_and_hashes_a_real_small_xet_backed_file_and_reports_its_size"
+    "--skip=xet_fetch::tests::stream_to_writer_downloads_a_real_small_xet_backed_file"
+    "--skip=xet_fetch::tests::stream_to_writer_rejects_an_invalid_hash_cleanly"
+    # pulls a model from docker.io
+    "--skip=launch_qwen_with_model"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Run any agent on any model, models stored as OCI images";
+    homepage = "https://llmmanorg.github.io/";
+    changelog = "https://github.com/llmmanorg/llmman/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "llmman";
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
diff --git a/pkgs/by-name/ll/llmman/update.sh b/pkgs/by-name/ll/llmman/update.sh
new file mode 100755
index 000000000000..fdf9b0fad47d
--- /dev/null
+++ b/pkgs/by-name/ll/llmman/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gawk gnugrep gnused git nix nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+repo=https://github.com/llmmanorg/llmman
+
+# Skip upstream's `bNNNN` tags and its `docs-assets` release.
+nix-update --version-regex '^v([0-9.]+)$' llmman
+
+file=$(nix-instantiate --eval --raw -A llmman.meta.position | sed 's/:[0-9]*$//')
+version=$(nix-instantiate --eval --raw -A llmman.version)
+
+# Prefer the peeled commit if the tag is annotated.
+rev=$(git ls-remote --exit-code "$repo" "refs/tags/v$version" "refs/tags/v$version^{}" |
+  awk '{ sha = $1 } $2 ~ /\^\{\}$/ { peeled = $1 } END { print peeled ? peeled : sha }')
+sed -i "s|LLMMAN_GIT_DESCRIBE = \"[^\"]*\";|LLMMAN_GIT_DESCRIBE = \"${rev:0:7}\";|" "$file"
+
+# build.rs downloads its FETCHED_ASSETS at build time
+src=$(nix-build --no-out-link -A llmman.src)
+assets=$(sed -n '/^const FETCHED_ASSETS/,/\];/p' "$src/build.rs")
+if [[ $(grep -c 'url:' <<<"$assets") != 1 ]]; then
+  echo "update.sh: expected exactly one entry in build.rs's FETCHED_ASSETS:" >&2
+  echo "$assets" >&2
+  exit 1
+fi
+field() {
+  sed -n "s/^.*\b$1: \"\([^\"]*\)\".*$/\1/p" <<<"$assets"
+}
+assetPath=$(field path)
+assetUrl=$(field url)
+assetHash="sha256-$(nix-hash --type sha256 --to-base64 "$(field sha256)")"
+oldHash=$(nix-instantiate --eval --raw -A llmman.manateePng.outputHash)
+
+sed -i \
+  -e "s|\"[^\"]*\" = finalAttrs.manateePng;|\"$assetPath\" = finalAttrs.manateePng;|" \
+  -e "s|url = \"[^\"]*/releases/download/docs-assets/[^\"]*\";|url = \"$assetUrl\";|" \
+  -e "s|$oldHash|$assetHash|" \
+  "$file"
+
+for want in "\"${rev:0:7}\"" "\"$assetPath\"" "\"$assetUrl\"" "\"$assetHash\""; do
+  grep -qF "$want" "$file" || {
+    echo "update.sh: failed to write $want to $file" >&2
+    exit 1
+  }
+done
+
+# Check the hash
+nix-build --no-out-link -A llmman.manateePng >/dev/null
