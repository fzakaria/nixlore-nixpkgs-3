From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libunibreak: use a custom update script
Date: Wed, 11 Nov 2026 14:39:14 +0000
Message-ID: <586752.patch.f5a99d1320bb@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/f5a99d1320bbcbbb74b1a83a6276d4c8c94f698a
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen3.8 Flash
---
 pkgs/by-name/li/libunibreak/package.nix |  2 ++
 pkgs/by-name/li/libunibreak/update.sh   | 37 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100755 pkgs/by-name/li/libunibreak/update.sh

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index ed9d02f6b06b..2c4d5db67f9c 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://github.com/adah1972/libunibreak";
     changelog = "https://github.com/adah1972/libunibreak/blob/${finalAttrs.src.tag}/NEWS";
diff --git a/pkgs/by-name/li/libunibreak/update.sh b/pkgs/by-name/li/libunibreak/update.sh
new file mode 100755
index 000000000000..ff0007cc0d28
--- /dev/null
+++ b/pkgs/by-name/li/libunibreak/update.sh
@@ -0,0 +1,37 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils git gnugrep gnused jq nix-prefetch-github
+set -euo pipefail
+
+# Convert upstream tags, that are libunibreak_<major>_<minor>[_<patch>],
+# to the normal dotted version scheme
+
+attr="libunibreak"
+
+version=$(
+  git ls-remote --tags --refs https://github.com/adah1972/libunibreak |
+  cut -f2 \
+  | sed 's|refs/tags/||' \
+  | grep -E '^libunibreak_[0-9]+(_[0-9]+)*$' \
+  | sed -e 's/^libunibreak_//' -e 's/_/./g' \
+  | sort -V \
+  | tail -n1
+)
+tag="libunibreak_${version//./_}"
+
+file=$(nix-instantiate --eval --strict -A "$attr.meta.position" | tr -d '"' | cut -d: -f1)
+
+current_version=$(sed -nE 's/^[[:space:]]*version \? "([^"]*)".*/\1/p' "$file")
+
+if [ "$current_version" = "$version" ]; then
+  echo "$attr is already at $version"
+  exit 0
+fi
+
+hash=$(nix-prefetch-github --json --rev "$tag" adah1972 libunibreak | jq -r '.hash')
+
+sed -i -E \
+  -e "s|^([[:space:]]*version \? )\"[^\"]*\"|\\1\"$version\"|" \
+  -e "s|^([[:space:]]*hash \? )\"[^\"]*\"|\\1\"$hash\"|" \
+  "$file"
+
+echo "Updated $attr: $current_version -> $version (tag $tag)"
