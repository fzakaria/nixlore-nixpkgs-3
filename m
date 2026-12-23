From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-app: (linux) init at 7.49.0
Date: Wed, 23 Dec 2026 15:33:30 +0000
Message-ID: <606056.c7998444619@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056#issuecomment-7998444619
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#606056](https://github.com/NixOS/nixpkgs/pull/606056)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/51368107501/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9cceb980fbbdd90ea132ef36bb73cd4b7257d1f3 → 9cceb980fbbdd90ea132ef36bb73cd4b7257d1f3\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 9cceb980fbbdd90ea132ef36bb73cd4b7257d1f3 --head 9cceb980fbbdd90ea132ef36bb73cd4b7257d1f3 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/no/notion-app/update/jsconfig.json b/pkgs/by-name/no/notion-app/darwin/jsconfig.json
similarity index 100%
rename from pkgs/by-name/no/notion-app/update/jsconfig.json
rename to pkgs/by-name/no/notion-app/darwin/jsconfig.json
diff --git a/pkgs/by-name/no/notion-app/darwin/package.nix b/pkgs/by-name/no/notion-app/darwin/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..0fb796ab0e4fc09999136a7f0ce60d612b40f8a7
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/darwin/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  meta ? { },
+  updateScript ? ./update.mjs,
+}:
+let
+  info = lib.importJSON ./source.json;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "notion-app";
+  version = info.version;
+
+  src = fetchurl { inherit (info) url hash; };
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ unzip ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Notion.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit updateScript;
+  };
+
+  meta = meta // {
+    mainDarwinApp = "Notion.app";
+  };
+})
diff --git a/pkgs/by-name/no/notion-app/source.json b/pkgs/by-name/no/notion-app/darwin/source.json
similarity index 100%
rename from pkgs/by-name/no/notion-app/source.json
rename to pkgs/by-name/no/notion-app/darwin/source.json
diff --git a/pkgs/by-name/no/notion-app/update/update.mjs b/pkgs/by-name/no/notion-app/darwin/update.mjs
similarity index 97%
rename from pkgs/by-name/no/notion-app/update/update.mjs
rename to pkgs/by-name/no/notion-app/darwin/update.mjs
index c6a7e3e4baf919d809d213daf55f4ef74ac3ee61..7738901c97a7c92e1ff4ecf5df25b918e8e1cdce 100755
--- a/pkgs/by-name/no/notion-app/update/update.mjs
+++ b/pkgs/by-name/no/notion-app/darwin/update.mjs
@@ -52,7 +52,7 @@ async function getInfo(liveCheckFile) {
 }
 
 async function main() {
-  const filePath = path.join(__dirname, "../source.json");
+  const filePath = path.join(__dirname, "./source.json");
   /** @type {Info} */
   const oldInfo = JSON.parse(
     await fsPromises.readFile(filePath, { encoding: "utf-8" })
diff --git a/pkgs/by-name/no/notion-app/linux/notion.pgp b/pkgs/by-name/no/notion-app/linux/notion.pgp
new file mode 100644
index 0000000000000000000000000000000000000000..b794df7c8a1c4cdddd98a75ccdebfefadee38b9c
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/linux/notion.pgp
@@ -0,0 +1,30 @@
+-----BEGIN PGP PUBLIC KEY BLOCK-----
+
+mQINBGqV24EBEACsLPUQYaS68NotMht84WFru3vK5RJPnVyFJyRa5H6Hi6XLRMTv
+9hj9X9t11ii5ntmiIcgln0BnUxpvMMQpteRoBA6qT7QCt5wmu9mUK1gUF221tl1t
+YAaL+cHe2hI5CQusWbD8uI1MlXptdvU6dcZZpdWMwavjCcAUQfyhz9FidTAdmf9w
+FoKMn2ZGzgOTGhTuQXuYkgVtjQvvgLm1hVmQzvMuXomICBDy/EjLyNsI7XQpdBVW
+xyRjW0DSLO9Gk1GxcZPRJO8p+LPjCaHGsChW2EeokOCqgDlEskiffsvJDih8BtTZ
+WGw4YdTtNNxzlmGf6zNt9hjMKBDSwgznqVT8zMFvbkgtkvAmJpGUOqHAMURZIhmp
+UEC/1OwTSNP78FZPtD5nuF845NlonUyeSSgyiLoNhaoSQWmTT6/bFR5ssLvynqa7
+SDpTO+OuUDkezVKuKWsuqIb/PAfAOU2HlgXLn+fJkvGklGBb/xHRECvfsyKNIjqR
+XuAsdT9mS0M6n/twtdn6RuBS7fndg3GdxZV0frE7TruLqYeEH46yBC5YObvdkRcZ
+JUpesKoguB45lJzIqglJHYIaljK12LlehqYLQfl5+R1VsfTyzrCmIX0RuMt7/tPl
+HXfws2RFAclBPeR1h9Jhe15y+xGN2WG1XIo5Up07oUSso+eFRG91/t6+9QARAQAB
+tDNOb3Rpb24gRGVza3RvcCBMaW51eCA8ZGVza3RvcC1saW51eEBtYWtlbm90aW9u
+LmNvbT6JAnQEEwEIAF4WIQR7Zyc9rgUgUI1riw4b+GN2UAU4KQUCapXbgRsUgAAA
+AAAEAA5tYW51MiwyLjUrMS4xMiwwLDMDGy8EBQkDwmcABQsJCAcCAiICBhUKCQgL
+AgQWAgMBAh4HAheAAAoJEBv4Y3ZQBTgpIgoP/3UCLaNh3UrHvHLKIoYMqhfz3zTT
+3C/UWCQ8JrmF9ke0U4Bro0Z/UhT8TVD0nDFlmoVIDuwJAWm/iZngovGbGOBInkUo
+Rq2hbuP6DkD7hrBaXCtQW/1e7lKF30qg6nj5nA6LVgLN7/uxhMn/2IF8g9F4nuDC
+ihw/L7blaQmcdgozLLwfq7EKCILW2/ywUl9AQAGBr80kh9tau0hpczmOYo9l+cGk
+L4oelP5BJYr6T8Lz18FW5ZbuVu6N5PaK4lvqNZniLS/VQMVWTTd4uAIwRxzuxLnl
+tffFGmdurFpLji5JjBlB8Jpkbrv0WZjo8KJpRg4UqwLBnc2dixTWSAtpNxqPSIZe
+gmTZWFups2ZTB3RYcPyOGlFDae5n202tR2kzhxZ7QJkY18w99i7GiLd6L2hYLFzZ
+mZkRqNZL4843LLoUaBxFThCPaV0zkhLmGdOaaN2hZUSCnKskoNIi7wtlSWy1j6BK
+Icu0ANHf2KD9fTM1pZ7GUGsFpoVRAIZEzdjHRcjy8yhQDsWJsHWr8E/yiqMltdG9
+bEKW8EaptyXRtcgy1jTvwF7Y0ndLYn3XqnIyPoCJBhti7KGp6/1Hemp5jYC1FoY2
+4/SAk/74fqPQ2wSl0bvX5S5PfTjkqZHgQ+YJvy22Iu8WKNXp2QAJJQCxRL73RmPF
+OLJkOs3o/L5KAAKW
+=Mtvn
+-----END PGP PUBLIC KEY BLOCK-----
diff --git a/pkgs/by-name/no/notion-app/linux/package.nix b/pkgs/by-name/no/notion-app/linux/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..e78481d8edea4a5e4e5bd9dd1186b7f71c50347d
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/linux/package.nix
@@ -0,0 +1,245 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  autoPatchelfHook,
+  cacert,
+  gnupg,
+  makeShellWrapper,
+  ostree,
+  patchelf,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+
+  # runtime
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gtk3,
+  libGL,
+  libdbusmenu,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+  pipewire,
+  speechd-minimal,
+  systemdLibs,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
+
+  commandLineArgs ? "",
+  meta ? { },
+  updateScript ? ./update.sh,
+}:
+
+let
+  appId = "com.notion.app.desktop.notion";
+  remote = "https://app.linux-packages.notion.com";
+
+  sources = {
+    x86_64-linux = {
+      commit = "9724a04b3ced9854d16cf72194e4ba485d4550a1dc2073be6fc4f9255caba35c";
+      hash = "sha256-jE99PHRUXNtKUfk8NuUJcNmSJOojeSSbdfvOQTXgtc4=";
+    };
+    aarch64-linux = {
+      commit = "058f840afcf55c49c10e59d1d4eab41f71343eedcff7a83bbf61a4ab01694b63";
+      hash = "sha256-hQ6rey4jUGJmgPEOV5/armnCp7cezAxQPnROqoxNt4k=";
+    };
+  };
+
+  sourceInfo =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  fetchOstree =
+    {
+      name,
+      url,
+      commit,
+      gpgKey,
+      hash,
+    }:
+    stdenvNoCC.mkDerivation {
+      inherit
+        name
+        url
+        commit
+        gpgKey
+        ;
+
+      nativeBuildInputs = [
+        cacert
+        gnupg
+        ostree
+        patchelf
+        writableTmpDirAsHomeHook
+      ];
+
+      strictDeps = true;
+
+      outputHashMode = "recursive";
+      outputHash = hash;
+
+      buildCommand = ''
+        ostree init --repo=repo --mode=bare-user-only
+        ostree --repo=repo config set core.min-free-space-percent 0
+        ostree --repo=repo remote add --gpg-import=$gpgKey notion "$url"
+        ostree --repo=repo pull notion "$commit"
+        ostree --repo=repo checkout --user-mode "$commit" flatpak
+
+        # Keep only the Electron payload and desktop/icon exports; drop zypak & bundled libs
+        mkdir -p "$out/lib" "$out/share"
+        cp -a "flatpak/files/lib/${appId}" "$out/lib/${appId}"
+        cp -a "flatpak/export/share/applications" "$out/share/applications"
+        cp -a "flatpak/export/share/icons" "$out/share/icons"
+
+        # Remove upstream's hardcoded /nix/store RUNPATH inside the FOD so Nix's
+        # FOD reference scanner can never fail on an accidental hash collision
+        patchelf --remove-rpath \
+          "$out/lib/${appId}/resources/app.asar.unpacked/node_modules/node-pipewire/dist/binding/napi-v6/index.node"
+      '';
+    };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notion-app";
+  version = "7.49.0";
+
+  src = fetchOstree {
+    name = "notion-app-${finalAttrs.version}-src";
+    url = remote;
+    inherit (sourceInfo) commit hash;
+    gpgKey = ./notion.pgp;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    pipewire
+    stdenv.cc.cc.lib
+    systemdLibs
+  ];
+
+  # Appended to executable RUNPATHs by autoPatchelfHook for dlopen()'d libraries
+  runtimeDependencies = map lib.getLib [
+    alsa-lib # audio_proxy
+    libGL
+    libdbusmenu
+    libnotify
+    libpulseaudio
+    libsecret
+    libxcursor
+    pciutils
+    pipewire
+    speechd-minimal
+    vulkan-loader
+    wayland
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  # Run autoPatchelf manually in postFixup so we can patch progress_bar.node without
+  # using appendRunpaths (which would rewrite and corrupt static-pie binaries)
+  dontAutoPatchelf = true;
+  # Wrap only the final entrypoint in postFixup instead of every helper binary
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/notion-app" "$out/bin"
+    cp -a "lib/${appId}/." "$out/lib/notion-app/"
+
+    # Drop chrome-sandbox since Nix store paths cannot be setuid
+    rm -f "$out/lib/notion-app/chrome-sandbox"
+
+    # Replace bundled vulkan-loader so /run/opengl-driver ICDs are discovered on NixOS
+    ln -sf "${lib.getLib vulkan-loader}/lib/libvulkan.so.1" "$out/lib/notion-app/libvulkan.so.1"
+
+    # Desktop entry
+    install -Dm644 \
+      "share/applications/${appId}.desktop" \
+      "$out/share/applications/${appId}.desktop"
+    substituteInPlace "$out/share/applications/${appId}.desktop" \
+      --replace-fail "Exec=electron-wrapper %u" $'Exec=notion-app %U\nStartupWMClass=notion'
+
+    # Icons
+    for icon in share/icons/hicolor/*/apps/${appId}.png; do
+      size="''${icon#share/icons/hicolor/}"
+      size="''${size%%/*}"
+      install -Dm644 "$icon" \
+        "$out/share/icons/hicolor/$size/apps/${appId}.png"
+    done
+
+    runHook postInstall
+  '';
+
+  # Run in postFixup so wrapGAppsHook3 has already populated gappsWrapperArgs
+  postFixup = ''
+    autoPatchelf -- "$out"
+    patchelf --add-rpath "${lib.getLib wayland}/lib" \
+      "$out/lib/notion-app/resources/app.asar.unpacked/node_modules/@notionhq/desktop-native-ui/progress_bar.node"
+
+    makeShellWrapper "$out/lib/notion-app/Notion" "$out/bin/notion-app" \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
+
+    ln -s notion-app "$out/bin/notion-desktop"
+  '';
+
+  passthru = {
+    inherit updateScript;
+  };
+
+  meta = meta // {
+    mainProgram = "notion-app";
+  };
+})
diff --git a/pkgs/by-name/no/notion-app/linux/update.sh b/pkgs/by-name/no/notion-app/linux/update.sh
new file mode 100755
index 0000000000000000000000000000000000000000..503b1b1931fcbc430203f6df4f3f6484f5d5f2f8
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/linux/update.sh
@@ -0,0 +1,117 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p cacert curl gawk gitMinimal gnupg gnused ostree
+#shellcheck shell=bash
+
+set -euo pipefail
+
+remote="https://app.linux-packages.notion.com"
+appId="com.notion.app.desktop.notion"
+attrPath="${UPDATE_NIX_ATTR_PATH:-notion-app}"
+pkgDir="pkgs/by-name/no/notion-app/linux"
+pkgFile="$pkgDir/package.nix"
+gpgKey="$pkgDir/notion.pgp"
+
+cd "$(git rev-parse --show-toplevel)"
+
+x86Commit="$(curl -fsSL "$remote/refs/heads/app/$appId/x86_64/stable" | tr -d '[:space:]')"
+armCommit="$(curl -fsSL "$remote/refs/heads/app/$appId/aarch64/stable" | tr -d '[:space:]')"
+
+for commit in "$x86Commit" "$armCommit"; do
+  if [[ ! "$commit" =~ ^[0-9a-f]{64}$ ]]; then
+    echo "Unexpected OSTree commit hash: $commit" >&2
+    exit 1
+  fi
+done
+
+tmp="$(mktemp -d)"
+trap 'rm -rf "$tmp"' EXIT
+mkdir -p "$tmp/home"
+
+HOME="$tmp/home" ostree init --repo="$tmp/repo" --mode=bare-user-only
+ostree --repo="$tmp/repo" config set core.min-free-space-percent 0
+HOME="$tmp/home" ostree --repo="$tmp/repo" remote add --gpg-import="$gpgKey" notion "$remote"
+HOME="$tmp/home" ostree --repo="$tmp/repo" pull --commit-metadata-only notion "$x86Commit" "$armCommit" >/dev/null
+
+commit_version() {
+  local commit="$1"
+  ostree --repo="$tmp/repo" show "$commit" |
+    awk 'match($0, /Notion-(arm64-)?([0-9]+(\.[0-9]+)+)\.flatpak/, m) { print m[2]; exit }'
+}
+
+x86Version="$(commit_version "$x86Commit")"
+armVersion="$(commit_version "$armCommit")"
+
+if [[ -z "$x86Version" || -z "$armVersion" ]]; then
+  echo "Failed to parse version from OSTree commit metadata (x86_64='$x86Version', aarch64='$armVersion')" >&2
+  exit 1
+fi
+
+if [[ "$x86Version" != "$armVersion" ]]; then
+  echo "Architecture version mismatch: x86_64 is $x86Version, aarch64 is $armVersion" >&2
+  exit 1
+fi
+
+newVersion="$x86Version"
+
+oldVersion="$(awk 'match($0, /^[[:space:]]*version = "([^"]+)";/, m) { print m[1]; exit }' "$pkgFile")"
+oldX86Commit="$(sed -nE '/x86_64-linux = \{/,/\};/ s/^[[:space:]]*commit = "([^"]+)";/\1/p' "$pkgFile")"
+oldArmCommit="$(sed -nE '/aarch64-linux = \{/,/\};/ s/^[[:space:]]*commit = "([^"]+)";/\1/p' "$pkgFile")"
+oldX86Hash="$(sed -nE '/x86_64-linux = \{/,/\};/ s/^[[:space:]]*hash = "([^"]+)";/\1/p' "$pkgFile")"
+oldArmHash="$(sed -nE '/aarch64-linux = \{/,/\};/ s/^[[:space:]]*hash = "([^"]+)";/\1/p' "$pkgFile")"
+
+if [[ "$newVersion" == "$oldVersion" \
+   && "$x86Commit" == "$oldX86Commit" \
+   && "$armCommit" == "$oldArmCommit" \
+   && -n "$oldX86Hash" \
+   && -n "$oldArmHash" ]]; then
+  echo "notion-app (linux) is already up to date ($oldVersion)."
+  exit 0
+fi
+
+prefetch_hash() {
+  local arch="$1"
+  local commit="$2"
+  local log hash
+
+  echo "Prefetching $arch OSTree commit $commit..." >&2
+
+  log="$(nix-build --no-out-link -E "
+    let
+      pkgs = import ./. { config.allowUnfree = true; };
+    in
+    pkgs.${attrPath}.src.overrideAttrs {
+      name = \"notion-app-prefetch-${arch}\";
+      commit = \"${commit}\";
+      outputHash = pkgs.lib.fakeHash;
+    }
+  " 2>&1 || true)"
+
+  hash="$(sed -nE 's/^[[:space:]]*got:[[:space:]]*(sha256-[A-Za-z0-9+/=]+)[[:space:]]*$/\1/p' <<< "$log" | tail -n1)"
+  if [[ -z "$hash" ]]; then
+    echo "Failed to extract NAR hash for $arch ($commit):" >&2
+    printf '%s\n' "$log" >&2
+    exit 1
+  fi
+
+  printf '%s\n' "$hash"
+}
+
+if [[ "$x86Commit" == "$oldX86Commit" && -n "$oldX86Hash" ]]; then
+  x86Hash="$oldX86Hash"
+else
+  x86Hash="$(prefetch_hash x86_64 "$x86Commit")"
+fi
+
+if [[ "$armCommit" == "$oldArmCommit" && -n "$oldArmHash" ]]; then
+  armHash="$oldArmHash"
+else
+  armHash="$(prefetch_hash aarch64 "$armCommit")"
+fi
+
+sed -i -E \
+  -e "s|^([[:space:]]*version = \")[^\"]+(\";)|\1${newVersion}\2|" \
+  -e "/x86_64-linux = \{/,/\};/ { s|^([[:space:]]*commit = \")[^\"]+(\";)|\1${x86Commit}\2|; s|^([[:space:]]*hash = )[^;]+(;)|\1\"${x86Hash}\"\2|; }" \
+  -e "/aarch64-linux = \{/,/\};/ { s|^([[:space:]]*commit = \")[^\"]+(\";)|\1${armCommit}\2|; s|^([[:space:]]*hash = )[^;]+(;)|\1\"${armHash}\"\2|; }" \
+  "$pkgFile"
+
+echo "Updated notion-app (linux): ${oldVersion:-unknown} -> $newVersion"
diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index 767bda0e3b337f46a43cf026e9796452a468aac5..ed4d12ce693ff94b5a3c17df76b7337b3b1e58f2 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -1,42 +1,37 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
-  unzip,
+  callPackage,
+  commandLineArgs ? "",
 }:
 let
-  info = lib.importJSON ./source.json;
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "notion-app";
-  version = info.version;
-
-  src = fetchurl { inherit (info) url hash; };
-
-  sourceRoot = ".";
-  nativeBuildInputs = [ unzip ];
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Notion.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update/update.mjs;
+  updateScript = {
+    command = [ ./update.sh ];
+    supportedFeatures = [ "commit" ];
+  };
 
   meta = {
-    description = "App to write, plan, collaborate, and get organised";
-    homepage = "https://www.notion.so/";
-    license = lib.licenses.unfree;
+    description = "Official Notion desktop app";
+    homepage = "https://www.notion.com/desktop";
+    license = lib.licenses.unfree; # https://app.notion.com/terms
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
-      xiaoxiangmoe
+      phanirithvij # linux maintenance
       pradyuman
+      xiaoxiangmoe
     ];
     platforms = [
       "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
     ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-})
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin/package.nix {
+    inherit meta updateScript;
+  }
+else
+  callPackage ./linux/package.nix {
+    inherit commandLineArgs meta updateScript;
+  }
diff --git a/pkgs/by-name/no/notion-app/update.sh b/pkgs/by-name/no/notion-app/update.sh
new file mode 100755
index 0000000000000000000000000000000000000000..697b9c456145beca3d7556efa81a4e7186e43c0c
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/update.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gawk gitMinimal jq
+#shellcheck shell=bash
+
+set -euo pipefail
+
+dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+attrPath="${UPDATE_NIX_ATTR_PATH:-notion-app}"
+pkgDir="pkgs/by-name/no/notion-app"
+
+cd "$(git rev-parse --show-toplevel)"
+
+oldDarwin="$(jq -r '.version' "$pkgDir/darwin/source.json")"
+oldLinux="$(awk 'match($0, /^[[:space:]]*version = "([^"]+)";/, m) { print m[1]; exit }' "$pkgDir/linux/package.nix")"
+
+"$dir/darwin/update.mjs" >&2
+if [[ "$(uname -s)" == "Linux" ]]; then
+  "$dir/linux/update.sh" >&2
+fi
+
+newDarwin="$(jq -r '.version' "$pkgDir/darwin/source.json")"
+newLinux="$(awk 'match($0, /^[[:space:]]*version = "([^"]+)";/, m) { print m[1]; exit }' "$pkgDir/linux/package.nix")"
+
+changes="[]"
+if [[ -n "$(git status --porcelain -- "$pkgDir/darwin/source.json")" ]]; then
+  changes="$(jq -nc \
+    --argjson c "$changes" \
+    --arg a "$attrPath" \
+    --arg o "$oldDarwin" \
+    --arg n "$newDarwin" \
+    --arg f "$pkgDir/darwin/source.json" \
+    '$c + [{ attrPath: $a, oldVersion: $o, newVersion: $n, files: [$f], commitMessage: "\($a): (darwin) \($o) -> \($n)" }]')"
+fi
+
+if [[ -n "$(git status --porcelain -- "$pkgDir/linux/package.nix")" ]]; then
+  changes="$(jq -nc \
+    --argjson c "$changes" \
+    --arg a "$attrPath" \
+    --arg o "$oldLinux" \
+    --arg n "$newLinux" \
+    --arg f "$pkgDir/linux/package.nix" \
+    '$c + [{ attrPath: $a, oldVersion: $o, newVersion: $n, files: [$f], commitMessage: "\($a): (linux) \($o) -> \($n)" }]')"
+fi
+
+printf '%s\n' "$changes"
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

⏩ → ✅ · 1 package
- `notion-app`

---

---
### `x86_64-linux`

⏩ → ✅ · 1 package
- `notion-app`
