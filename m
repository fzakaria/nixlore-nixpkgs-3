From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheat-engine: init at 7.7.3.1
Date: Sat, 05 Sep 2026 15:51:51 +0000
Message-ID: <560244.patch.118b0bf76d87@nixpkgs.nixlore.dev>
In-Reply-To: <560244@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244/commits/118b0bf76d87b4f3fc42e272e2088c64c93b8a67
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cheat-engine/package.nix | 127 +++++++++++++++++++++++
 pkgs/by-name/ch/cheat-engine/update.sh   |  71 +++++++++++++
 2 files changed, 198 insertions(+)
 create mode 100644 pkgs/by-name/ch/cheat-engine/package.nix
 create mode 100755 pkgs/by-name/ch/cheat-engine/update.sh

diff --git a/pkgs/by-name/ch/cheat-engine/package.nix b/pkgs/by-name/ch/cheat-engine/package.nix
new file mode 100644
index 000000000000..f76f790e31f3
--- /dev/null
+++ b/pkgs/by-name/ch/cheat-engine/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  qt6Packages,
+  libGL,
+  gtk3,
+  libx11,
+  zlib,
+  kdePackages,
+  pipewire,
+}:
+let
+  runtimeBins = [
+    kdePackages.kdialog
+  ];
+
+  runtimeLibs = [
+    libGL
+    pipewire
+  ];
+
+  # The zip ships no app icon, so use the official logo from the
+  # cheat-engine repo, pinned to a commit for reproducibility.
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/cheat-engine/cheat-engine/ec45d5f47f92a239ba0bf51ec5d04a7509c3fd37/Cheat%20Engine/images/celogo.png";
+    hash = "sha256-MNq3cEvgjE7Jl5isoajMTt2CutdjuvwKidZdM0aYFuo=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "cheat-engine";
+  version = "7.7.3.1";
+
+  src = fetchurl {
+    url = "https://cheatengine.org/download/CheatEngineLinux7731.zip";
+    hash = "sha256-uL9c7Ytgjttf/s7j9b2kiY6qn/6k96L3ZGj/jCWNxCo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    copyDesktopItems
+
+    wrapGAppsHook3
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gtk3
+    qt6Packages.qtbase
+    qt6Packages.libqtpas
+    libx11
+    libGL
+    zlib
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cheat-engine";
+      exec = "cheat-engine";
+      icon = "cheat-engine";
+      desktopName = "Cheat Engine";
+      comment = "Memory scanner/debugger for games";
+      categories = [
+        "Game"
+        "Utility"
+      ];
+    })
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip -q "$src"
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/cheat-engine" "$out/bin"
+    cp -r ./* "$out/share/cheat-engine/"
+    install -Dm644 "${icon}" "$out/share/icons/hicolor/128x128/apps/cheat-engine.png"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeWrapper \
+      "$out/share/cheat-engine/cheatengine-x86_64" \
+      "$out/bin/cheat-engine" \
+      "''${gappsWrapperArgs[@]}" \
+      "''${qtWrapperArgs[@]}" \
+      --prefix PATH : "${lib.makeBinPath runtimeBins}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+      --chdir "$out/share/cheat-engine"
+  '';
+
+  # No GitHub/GitLab/etc. release source nix-update can check, so this ships
+  # a custom script that reads the version off the downloads page.
+  passthru.updateScript = [ ./update.sh ];
+
+  meta = {
+    description = "Memory scanner/debugger for games, used for educational purposes";
+    homepage = "https://cheatengine.org/";
+    license = lib.licenses.unfree;
+    knownVulnerabilities = [
+      "Author may include malware and adware"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cheat-engine";
+    maintainers = [ lib.maintainers.mschuwalow ];
+  };
+}
diff --git a/pkgs/by-name/ch/cheat-engine/update.sh b/pkgs/by-name/ch/cheat-engine/update.sh
new file mode 100755
index 000000000000..2ab07d9806a4
--- /dev/null
+++ b/pkgs/by-name/ch/cheat-engine/update.sh
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix perl git
+# shellcheck shell=bash
+
+# Cheat Engine ships no GitHub/GitLab releases page that nix-update
+# understands, but its downloads page is the canonical source of the
+# latest Linux zip. Version "7.7.1" is encoded in the URL as "771".
+
+set -euo pipefail
+
+attr="${UPDATE_NIX_ATTR_PATH:-cheat-engine}"
+index_url="https://cheatengine.org/index.php"
+linux_user_agent="Mozilla/5.0 (X11; Linux x86_64; rv:159.0) Gecko/20100101 Firefox/159.0"
+downloads_base_url="https://cheatengine.org/download/"
+
+repo_root="$(git rev-parse --show-toplevel)"
+system="$(nix eval --impure --raw --expr 'builtins.currentSystem')"
+
+result=$(nix --extra-experimental-features nix-command eval --impure --raw --expr "
+  let
+    pkg = (import \"$repo_root\" { }).\"$attr\";
+    pos = builtins.unsafeGetAttrPos \"version\" pkg;
+  in
+  pos.file + \"\n\" + pkg.version + \"\n\" + pkg.src.url + \"\n\" + pkg.src.outputHash
+")
+
+deriv_file=$(printf '%s' "$result" | sed -n 1p)
+old_version=$(printf '%s' "$result" | sed -n 2p)
+old_url=$(printf '%s' "$result" | sed -n 3p)
+old_hash=$(printf '%s' "$result" | sed -n 4p)
+
+page=$(curl -sSL --user-agent "$linux_user_agent" --compressed "$index_url")
+
+# The downloads page names the version explicitly ("Download Cheat Engine
+# 7.7.1 For Linux"), which handles multi-digit major/minor/patch correctly
+# instead of reverse-parsing the dot-stripped URL suffix.
+new_version=$(printf '%s' "$page" | grep -oE 'Download Cheat Engine [0-9.]+ For Linux' | grep -oE '[0-9.]+' | head -n1)
+if [[ -z "$new_version" ]]; then
+  echo "$attr: failed to find the Linux version on $index_url" >&2
+  exit 1
+fi
+
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "$attr: already up to date ($old_version)"
+  exit 0
+fi
+
+# The download URL is the version with dots stripped (7.7.1 -> 771). Cross-check
+# the full expected link against the page so a site-side naming change is caught.
+url_suffix="${new_version//./}"
+new_url="${downloads_base_url}CheatEngineLinux${url_suffix}.zip"
+if ! printf '%s' "$page" | grep -qF "$new_url"; then
+  echo "$attr: expected $new_url on $index_url but did not find it" >&2
+  exit 1
+fi
+
+raw_new_hash=$(nix-prefetch-url --type sha256 "$new_url" 2>/dev/null)
+new_hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$raw_new_hash")
+
+# Replace literally with perl: \Q..\E quotes the search string so the SRI hash
+# and URL (which contain '+', '/', etc.) are matched verbatim, unlike sed -E.
+replace_lit() {
+  local old="$1" new="$2" file="$3"
+  OLD="$old" NEW="$new" perl -i -pe 's/\Q$ENV{OLD}\E/$ENV{NEW}/' "$file"
+}
+
+replace_lit "version = \"$old_version\"" "version = \"$new_version\"" "$deriv_file"
+replace_lit "url = \"$old_url\"" "url = \"$new_url\"" "$deriv_file"
+replace_lit "hash = \"$old_hash\"" "hash = \"$new_hash\"" "$deriv_file"
+
+echo "$attr: $old_version -> $new_version"
