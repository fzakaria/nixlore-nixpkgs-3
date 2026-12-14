From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] phosh-osk-data: init at 0.58.0
Date: Mon, 14 Dec 2026 21:28:59 +0000
Message-ID: <602501.patch.7dee145788af@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/7dee145788afb04c4d247abf6d9a1308e219b3c5
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212859.G0paWV4GXEwS6Uj0FXIaqTNtOwsQH4L88vx9wEvJ6nU@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh-osk-data/package.nix  | 50 ++++++++++++++++++
 pkgs/by-name/ph/phosh-osk-data/sources.json | 20 +++++++
 pkgs/by-name/ph/phosh-osk-data/update.sh    | 58 +++++++++++++++++++++
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-osk-data/package.nix
 create mode 100644 pkgs/by-name/ph/phosh-osk-data/sources.json
 create mode 100755 pkgs/by-name/ph/phosh-osk-data/update.sh

diff --git a/pkgs/by-name/ph/phosh-osk-data/package.nix b/pkgs/by-name/ph/phosh-osk-data/package.nix
new file mode 100644
index 000000000000..6035c90701ba
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-osk-data/package.nix
@@ -0,0 +1,50 @@
+let
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+in
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  languages ? lib.mapAttrsToList (lang: _: lang) sources.languages,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit (sources) version;
+  pname = "phosh-osk-data";
+
+  srcs = map (
+    lang:
+    fetchurl {
+      url = "https://data.phosh.mobi/osk-data/${finalAttrs.version}/presage/database_${lang}.db";
+      hash = sources.languages.${lang};
+    }
+  ) languages;
+
+  dontUnpack = true;
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"/share/phosh/osk/presage
+  ''
+  + lib.concatMapStringsSep "\n" (data: ''
+    ln -s ${data} "$out"/share/phosh/osk/presage/${data.name}
+  '') finalAttrs.srcs
+  + ''
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "OSK completion data for Phosh";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-osk-data";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-osk-data/-/blob/v${finalAttrs.version}/NEWS";
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    license = with lib.licenses; [ cc-by-sa-40 ];
+  };
+})
diff --git a/pkgs/by-name/ph/phosh-osk-data/sources.json b/pkgs/by-name/ph/phosh-osk-data/sources.json
new file mode 100644
index 000000000000..452e587170c3
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-osk-data/sources.json
@@ -0,0 +1,20 @@
+{
+  "version": "0.58.0",
+  "languages": {
+    "bg": "sha256-w/CyGSlDIF12yZGwcUC3o2ViC6C8W5BcTb7DdSbe54o=",
+    "de": "sha256-lBNpw7/6En+R3KGAbK+EeVkUPk/GBG2s325B/+farEU=",
+    "en": "sha256-S8L+aZ8XY4W/vZfZViSJkLPx3Xxa/FWWiORIsyFD+hw=",
+    "es": "sha256-qFuv1cGVIhgq6NjoV1xhsQopToCw7nULQeJmAimNOv0=",
+    "fi": "sha256-2pvbcq3OmtEhmJcFKPG1dfzoFLsoZd855SYaQRAEha8=",
+    "fr": "sha256-kyojP4xqUaKkxBI7hxZN/ilxNZ9RxE1emf6xJuLJY/s=",
+    "it": "sha256-VoUFgDYIt0/azHpiIsrvQUDXpTYLV2VdKR1MD2VBks8=",
+    "nl": "sha256-TMaVCb0Jk28U0ZHzUsC5Rf6J4I0q3HD6Uo0Zfw6UvpA=",
+    "pl": "sha256-E/YxLLAZdxjr+x391EMNcEwur1QyY/2Fr3Kk7P3ho3A=",
+    "pt": "sha256-5OCLom8Iyk2dMryEe+qwASnZEewE/w5kB6XfSLECHEM=",
+    "ru": "sha256-R609quyMQ4x0eBG0gg8zja00R/puC7fkLjycvg/h0vQ=",
+    "se": "sha256-ZbCW/tExfWeypIooz1zEp4rsAIQMNWJ/XCRMsEy3l+U=",
+    "sr": "sha256-nPsZu3HtdDW1WZ7e/h6/sTqvAABiXqS/LrDOZ9Wu+eg=",
+    "tr": "sha256-BuwAw97AG6MCH6pyrOTKmtneqHvgdCLg7yKLTQh4YJU=",
+    "uk": "sha256-n+rvIDLeKtumwLh+R0fXjBh3hLxpxdixiJiYwxv1mr0="
+  }
+}
diff --git a/pkgs/by-name/ph/phosh-osk-data/update.sh b/pkgs/by-name/ph/phosh-osk-data/update.sh
new file mode 100755
index 000000000000..ce181d5b2a5c
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-osk-data/update.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl git jq coreutils
+set -euo pipefail
+
+cd "$(git rev-parse --show-toplevel)"
+
+base_url="https://data.phosh.mobi/osk-data/"
+
+# Taken from pkgs/build-support/fetchurl/builder.sh
+curlVersion=$(curl -V | head -1 | cut -d' ' -f2)
+curl=(
+    curl
+    --location
+    --max-redirs 20
+    --retry 3
+    --retry-all-errors
+    --user-agent "curl/$curlVersion nixpkgs updater"
+)
+
+versions=()
+while read -r line; do
+  if [[ "$line" == *'<a href="'*.*.*'/">'* ]]; then
+    line="${line#*<a href=\"}"
+    line="${line%%\">*}"
+    line="${line%%/}"
+    versions+=("$line")
+  fi
+done < <("${curl[@]}" -sS "$base_url")
+
+if [[ "${#versions[@]}" -gt 0 ]]; then
+  latest_tag=$(printf "%s\n" "${versions[@]}" | sort -V | tail -n1)
+  json='{"version":"'"$latest_tag"'"}'
+else
+  echo "Could not find any versions at $base_url" >&2
+  exit 1
+fi
+
+while read -r line; do
+  if [[ "$line" == *'<a href="database_'*'.db">'* ]]; then
+    # Get all available languages from href attributes
+    line="${line#*<a href=\"}"
+    line="${line%%\">*}"
+    line="${line#*database_}"
+    line="${line%%.db}"
+
+    echo "Fetching '$line'"
+
+    # Convert sha256sum into SRI
+    hash=$("${curl[@]}" --progress-bar "$base_url$latest_tag/presage/database_$line.db" | sha256sum)
+    hash="${hash:0:64}"
+    hash=$(nix-hash --type sha256 --to-sri "$hash")
+
+    # Add hash to JSON
+    json=$(echo "$json" | jq -rc '.languages += {"'"$line"'": "'"$hash"'"}')
+  fi
+done < <("${curl[@]}" -sS "$base_url$latest_tag/presage")
+
+echo "$json" | jq > pkgs/by-name/ph/phosh-osk-data/sources.json
