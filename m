From: "Ian Getz" <7103964+iangetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-cli: fix update script
Date: Sun, 20 Dec 2026 20:04:01 +0000
Message-ID: <605182.patch.fddc49ae0e48@nixpkgs.nixlore.dev>
In-Reply-To: <605182@nixpkgs.nixlore.dev>
References: <605182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605182/commits/fddc49ae0e48577fa30957804c70282a8fef1f86
X-GitHub-Login: iangetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linode-cli version is not updating.

The spec URL (linode.com/docs/api/openapi.yaml) is no longer available,
so the version lookup gets an empty result and the script aborts.

The script also edits ./default.nix but the package is defined in
package.nix. And it hashes the GitHub tag tarball when fetchPypi needs
the PyPI sdist hash.

The fix reads the version from PyPI, hashes the sdist, and writes to
package.nix. The spec step is removed because the linode.com spec URL
is no longer available and newer specs are openapi.json.

In testing this PR, the script bumped package.nix to 5.72.0, and the
hash matched PyPI's sdist digest.

Known issues that will be addressed in an upcoming PR
- build 5.72.0 fails on spec, x-linode-cli-command is missing
- new pytimeparse dependency is not declared yet

A follow-up PR will update the versions and restore spec handling.

Assisted-by: OpenCode (Claude Haiku 5.5)
---
 pkgs/by-name/li/linode-cli/update.sh | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/li/linode-cli/update.sh b/pkgs/by-name/li/linode-cli/update.sh
index 8bd0bfe8602e..9fdc229c4da6 100755
--- a/pkgs/by-name/li/linode-cli/update.sh
+++ b/pkgs/by-name/li/linode-cli/update.sh
@@ -1,30 +1,21 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused jq yq-go
+#!nix-shell -i bash -p curl jq gnused
 
 set -x -eu -o pipefail
 
 cd $(dirname "${BASH_SOURCE[0]}")
 
-SPEC_VERSION=$(curl -s https://www.linode.com/docs/api/openapi.yaml | yq eval '.info.version' -)
+PYPI_JSON=$(curl -s https://pypi.org/pypi/linode-cli/json)
 
-SPEC_SHA256=$(nix-prefetch-url --quiet https://raw.githubusercontent.com/linode/linode-api-docs/v${SPEC_VERSION}/openapi.yaml)
+VERSION=$(echo "$PYPI_JSON" | jq -r '.info.version')
 
-VERSION=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    -H "Accept: application/vnd.github.v3+json" \
-    "https://api.github.com/repos/linode/linode-cli/tags" \
-    | jq 'map(.name)' \
-    | grep '"' \
-    | sed 's/[ ",(^v)]//g' \
-    | grep -v -e rc -e list \
-    | cut -d '"' -f4 | sort -rV | head -n 1)
+SDIST_URL=$(echo "$PYPI_JSON" | jq -r '.urls[] | select(.packagetype == "sdist") | .url')
 
-SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linode/linode-cli/archive/refs/tags/v${VERSION}.tar.gz)
+SHA256=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$SDIST_URL")")
 
 setKV () {
-    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
+    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./package.nix
 }
 
-setKV specVersion ${SPEC_VERSION}
-setKV specHash ${SPEC_SHA256}
 setKV version ${VERSION}
 setKV hash ${SHA256}
