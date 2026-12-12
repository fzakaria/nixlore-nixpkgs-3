From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: only refresh hashes in nix-update update step
Date: Sat, 12 Dec 2026 21:33:44 +0000
Message-ID: <601543.patch.97fbbcbbae60@nixpkgs.nixlore.dev>
In-Reply-To: <601543@nixpkgs.nixlore.dev>
References: <601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543/commits/97fbbcbbae6066e5dccdb967fdb4b0d062fc785b
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-astra)
Assisted-by: OpenCode (Muse Ember 1.1 Free)
---
 pkgs/by-name/co/codex/package.nix            | 8 +-------
 pkgs/by-name/co/codex/update-build-commit.sh | 9 ++++++++-
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 58839f889dc3..b7ae95837fa1 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -275,13 +275,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     ./update-build-commit.sh
-    (nix-update-script {
-      extraArgs = [
-        "--use-github-releases"
-        "--version-regex"
-        "^rust-v(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    })
+    (nix-update-script { extraArgs = [ "--version=skip" ]; })
     ./update-librusty.sh
   ];
 
diff --git a/pkgs/by-name/co/codex/update-build-commit.sh b/pkgs/by-name/co/codex/update-build-commit.sh
index 1962e9df2b7c..5a31dc267407 100755
--- a/pkgs/by-name/co/codex/update-build-commit.sh
+++ b/pkgs/by-name/co/codex/update-build-commit.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused
+#!nix-shell -i bash -p curl jq gnused common-updater-scripts
 # shellcheck shell=bash
 
 set -eu -o pipefail
@@ -9,6 +9,10 @@ package_file="$package_dir/package.nix"
 release=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
   "https://api.github.com/repos/openai/codex/releases/latest")
 tag=$(jq --exit-status --raw-output '.tag_name' <<<"$release")
+if [[ ! "$tag" =~ ^rust-v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+  echo "Unexpected Codex release tag: $tag" >&2
+  exit 1
+fi
 commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
   "https://api.github.com/repos/openai/codex/commits/$tag" \
   | jq --exit-status --raw-output '.sha')
@@ -16,3 +20,6 @@ commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
 sed --in-place --regexp-extended \
   "s|buildCommit = \"[0-9a-f]{40}\";|buildCommit = \"$commit\";|" \
   "$package_file"
+
+(cd "$package_dir/../../../.." && update-source-version "${UPDATE_NIX_ATTR_PATH:-codex}" "${tag#rust-v}" \
+  --file="$package_file")
