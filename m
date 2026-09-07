From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pulumi-bin: get versions without GitHub API in update.sh
Date: Mon, 07 Sep 2026 15:06:20 +0000
Message-ID: <560914.patch.cbae0c7c2215@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914/commits/cbae0c7c221595eb28db25e9e0866df4911ee05b
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script needed a version argument and an authenticated `gh`, so it
could only be run by hand. Now:

- the Pulumi version defaults to https://www.pulumi.com/latest-version,
  the endpoint the official installer uses; an explicit version can
  still be passed as the first argument.
- plugin versions come from the Pulumi registry API instead of the
  GitHub releases API, so no token is needed. The registry lists only
  the latest version of each package, so exactly one entry published by
  Pulumi is required.
- the script aborts if any version cannot be determined instead of
  writing a broken data.nix.

Assisted-by: Claude Code (Claude Fable 5.1, Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pu/pulumi-bin/update.sh | 50 ++++++++++++++++++----------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi-bin/update.sh b/pkgs/by-name/pu/pulumi-bin/update.sh
index 2b828fc3d87f..8a200a344f7a 100755
--- a/pkgs/by-name/pu/pulumi-bin/update.sh
+++ b/pkgs/by-name/pu/pulumi-bin/update.sh
@@ -1,21 +1,23 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gh
+#!nix-shell -i bash -p curl jq
 # shellcheck shell=bash
 # Bash 3 compatible for Darwin
 
-if ! gh auth status --hostname github.com >/dev/null 2>&1; then
-  if [ -z "${GITHUB_TOKEN}" ] || [ $# -ne 1 ]; then
-    echo >&2 "Login to github.com with gh or provide GITHUB_TOKEN env"
-    echo >&2 "usage: GITHUB_TOKEN=… ./update.sh pulumi-version"
-    exit 1
-  fi
-fi
+# usage: ./update.sh [pulumi-version]
+#
+# Without an argument the latest Pulumi release is used, so this script can run
+# unattended as `passthru.updateScript` (e.g. by r-ryantm). Plugin versions are
+# always taken from the Pulumi registry.
 
 SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
 
-# Version of Pulumi from
-# https://www.pulumi.com/docs/get-started/install/versions/
-VERSION=$1
+# Version of Pulumi, either given explicitly or the latest release as reported
+# by the same endpoint the official installer uses.
+VERSION="${1:-$(curl -fsSL https://www.pulumi.com/latest-version)}"
+if [ -z "${VERSION}" ]; then
+  echo >&2 "Could not determine the latest Pulumi version"
+  exit 1
+fi
 
 # An array of plugin names. The respective repository inside Pulumi's
 # GitHub organization is called pulumi-$name by convention.
@@ -61,18 +63,32 @@ pulumi_repos=(
   "yandex"
 )
 
-# Contains latest release ${VERSION} from
-# https://github.com/pulumi/pulumi-${NAME}/releases
+# Latest version of a plugin according to the Pulumi registry
+# (https://www.pulumi.com/registry/). Some names are also published by third
+# parties, hence the filter on publisher and source. The registry lists only
+# the latest version of each package, so exactly one entry must remain;
+# anything else is treated as an error rather than guessing.
+function latestPluginVersion() {
+  local plug="${1}"
+  curl -fsSL "https://api.pulumi.com/api/preview/registry/packages?name=${plug}" \
+    | jq -r --arg name "${plug}" '
+        [.packages[] | select(.name == $name and .publisher == "pulumi" and .source == "pulumi")]
+        | if length == 1 then .[0].version else empty end'
+}
 
-# Dynamically builds the plugin array, using the GitHub API for getting the
-# latest version.
+# Dynamically builds the plugin array.
 plugin_num=1
 plugins=()
 for key in "${pulumi_repos[@]}"; do
-  plugin="${key}=$(gh api "repos/pulumi/pulumi-${key}/releases/latest" --jq '.tag_name | sub("^v"; "")')"
+  version=$(latestPluginVersion "${key}")
+  if [ -z "${version}" ]; then
+    printf "\n" >&2
+    echo >&2 "Could not determine the latest version of pulumi-${key}"
+    exit 1
+  fi
+  plugin="${key}=${version}"
   printf "%20s: %s of %s\r" "${plugin}" "${plugin_num}" "${#pulumi_repos[@]}"
   plugins+=("${plugin}")
-  sleep 1
   ((++plugin_num))
 done
 printf "\n"
