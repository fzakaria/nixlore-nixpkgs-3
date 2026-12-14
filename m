From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] phosh-osk-data: init at 0.58.0
Date: Mon, 14 Dec 2026 21:28:59 +0000
Message-ID: <602501.patch.c155407f39f9@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c155407f39f9abd7f6860300a3f8e964b3e1e1cd
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212859.JZlEwCPwk_RLW0P7eH4o2V_EV4lpuFczM9vZ4FZh59c@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh-osk-data/package.nix  | 49 +++++++++++++++++++++
 pkgs/by-name/ph/phosh-osk-data/sources.json | 20 +++++++++
 pkgs/by-name/ph/phosh-osk-data/update.sh    | 43 ++++++++++++++++++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-osk-data/package.nix
 create mode 100644 pkgs/by-name/ph/phosh-osk-data/sources.json
 create mode 100755 pkgs/by-name/ph/phosh-osk-data/update.sh

diff --git a/pkgs/by-name/ph/phosh-osk-data/package.nix b/pkgs/by-name/ph/phosh-osk-data/package.nix
new file mode 100644
index 000000000000..297d2c13b5d3
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-osk-data/package.nix
@@ -0,0 +1,49 @@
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
+  ''
+  + lib.concatMapStringsSep "\n" (data: ''
+    install -Dm644 ${data} "$out/share/phosh/osk/presage/${data.name}"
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
index 000000000000..8c6f4a9b5df5
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-osk-data/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl git jq coreutils
+set -euo pipefail
+
+latest_tag=$(list-git-tags --url="https://gitlab.gnome.org/World/Phosh/phosh-osk-data.git" | sort -V | tail -n1)
+latest_tag=${latest_tag##v}
+json='{"version":"'"$latest_tag"'"}'
+
+cd "$(git rev-parse --show-toplevel)"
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
+base_url="https://data.phosh.mobi/osk-data/$latest_tag/presage"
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
+    hash=$("${curl[@]}" --progress-bar "$base_url/database_$line.db" | sha256sum)
+    hash="${hash:0:64}"
+    hash=$(nix-hash --type sha256 --to-sri "$hash")
+
+    # Add hash to JSON
+    json=$(echo "$json" | jq -rc '.languages += {"'"$line"'": "'"$hash"'"}')
+  fi
+done < <("${curl[@]}" -sS "$base_url/")
+
+echo "$json" | jq > pkgs/by-name/ph/phosh-osk-data/sources.json
