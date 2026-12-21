From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: improve update script
Date: Mon, 21 Dec 2026 01:28:21 +0000
Message-ID: <605299.patch.aa2552f78cb9@nixpkgs.nixlore.dev>
In-Reply-To: <605299@nixpkgs.nixlore.dev>
References: <605299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605299/commits/aa2552f78cb9f34205394c496082f0baa0d83990
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/go/google-cloud-sdk/update.sh | 32 ++++++++++++++++------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/update.sh b/pkgs/by-name/go/google-cloud-sdk/update.sh
index aea218cc1f87..f4d172b086f4 100755
--- a/pkgs/by-name/go/google-cloud-sdk/update.sh
+++ b/pkgs/by-name/go/google-cloud-sdk/update.sh
@@ -1,23 +1,36 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p nix jq curl
 
+set -euo pipefail
+
 CHANNEL_URL="https://dl.google.com/dl/cloudsdk/channels/rapid"
 BASE_URL="$CHANNEL_URL/downloads/google-cloud-sdk"
 
-PACKAGE_DIR=$(dirname -- "$0")
+PACKAGE_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"
+
+CURRENT_VERSION="${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --eval --raw -E "(import ${PACKAGE_DIR}/data.nix { }).version")}"
+VERSION="$(curl -fsSL "$CHANNEL_URL/components-2.json" | jq -r '.version')"
 
-VERSION=$(curl -s "$CHANNEL_URL/components-2.json" | jq -r '.version')
+if [[ "$VERSION" == "$CURRENT_VERSION" ]]; then
+    echo "google-cloud-sdk is already up to date ($VERSION)"
+    exit 0
+fi
 
 function genMainSrc() {
     local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"
-    local sha256
-    sha256=$(nix-prefetch-url "$url")
+    local sha256 hash
+    sha256="$(nix-prefetch-url --type sha256 "$url")"
+    hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --from nix32 --to sri "$sha256")"
     echo " {"
     echo "      url = \"${url}\";"
-    echo "      sha256 = \"${sha256}\";"
+    echo "      hash = \"${hash}\";"
     echo "    };"
 }
 
+tmp_data="$(mktemp "${PACKAGE_DIR}/data.nix.XXXXXX")"
+tmp_components="$(mktemp "${PACKAGE_DIR}/components.json.XXXXXX")"
+trap 'rm -f "$tmp_data" "$tmp_components"' EXIT
+
 {
     cat <<EOF
 # DO NOT EDIT! This file is generated automatically by update.sh
@@ -42,12 +55,15 @@ EOF
     echo "  };"
     echo "}"
 
-} > "${PACKAGE_DIR}/data.nix"
+} > "$tmp_data"
 
 # nixpkgs uses its own Python wrapper; do not generate bundled Python components.
-curl -s "${CHANNEL_URL}/components-v${VERSION}.json" | jq '
+curl -fsSL "${CHANNEL_URL}/components-v${VERSION}.json" | jq '
     .components |= map(
       select(.id | startswith("bundled-python3") | not)
       | .dependencies = ((.dependencies // []) | map(select(startswith("bundled-python3") | not)))
     )
-' > "${PACKAGE_DIR}/components.json"
+' > "$tmp_components"
+
+mv "$tmp_data" "${PACKAGE_DIR}/data.nix"
+mv "$tmp_components" "${PACKAGE_DIR}/components.json"
