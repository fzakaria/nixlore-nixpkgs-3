From: "JannickR2j1" <184571256+jannickr2j1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fred-tv: init at 1.9.2
Date: Fri, 18 Dec 2026 19:21:35 +0000
Message-ID: <604361.patch.d931def62036@nixpkgs.nixlore.dev>
In-Reply-To: <604361@nixpkgs.nixlore.dev>
References: <604361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604361/commits/d931def62036bca72c306f71060cc169bafebf8b
X-GitHub-Login: jannickr2j1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218192135.Yzg-lUYQSldTmBiVe-_rUJdzthrXFPig5b8StMigbCk@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/fr/fred-tv/package.nix | 108 ++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/fr/fred-tv/package.nix

diff --git a/pkgs/by-name/fr/fred-tv/package.nix b/pkgs/by-name/fr/fred-tv/package.nix
new file mode 100644
index 000000000000..464c1f365a4e
--- /dev/null
+++ b/pkgs/by-name/fr/fred-tv/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  aws-lc,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  libayatana-appindicator,
+  openssl,
+  sqlite,
+  webkitgtk_4_1,
+  ffmpeg,
+  mpv,
+  yt-dlp,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fred-tv";
+  version = "1.9.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Fredolx";
+    repo = "open-tv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jXPm4wmUglh+s1IyG/LOfKsgdTT9+i0OdI6Bpnkiyvg=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-/WhUS6RniyTNiRCecX5ffPq56aGy409AB9TR3J7ppU4=";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-HcxpsSJgn3qQaxeeg+jkH7g8PWQ0+t7DK7/mxvjZ6K8=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    aws-lc
+    gtk3
+    # Tauri probes AppIndicator when bundling even with the tray gated to macOS and Windows.
+    libayatana-appindicator
+    openssl
+    sqlite
+    webkitgtk_4_1
+  ];
+
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+
+  # Tauri invokes ng directly, outside npm run.
+  preBuild = ''
+    export PATH="$PWD/node_modules/.bin:$PATH"
+  '';
+
+  postInstall = ''
+    # Upstream's XDG entry matches AppStream and leaves renderer selection to WebKit.
+    id=dev.fredol.open-tv
+    rm "$out"/share/applications/*.desktop
+    substitute flatpak/open_tv.desktop "$out/share/applications/$id.desktop" \
+      --replace-fail "Exec=open_tv" "Exec=$out/bin/open_tv"
+
+    # Tauri labels the 256px image as 256x256@2.
+    icons="$out/share/icons/hicolor"
+    mv "$icons/256x256@2" "$icons/256x256"
+    for icon in "$icons"/*/apps/*.png; do
+      mv "$icon" "$(dirname "$icon")/$id.png"
+    done
+
+    # AppStream disallows plaintext URLs in descriptions. The homepage has its own tag.
+    mkdir -p "$out/share/metainfo"
+    substitute "flatpak/$id.metainfo.xml" "$out/share/metainfo/$id.metainfo.xml" \
+      --replace-fail " (https://github.com/Fredolx/open-tv)" ""
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : ${
+      lib.makeBinPath [
+        mpv
+        ffmpeg
+        yt-dlp
+      ]
+    })
+  '';
+
+  meta = {
+    description = "IPTV client with M3U and Xtream Codes support";
+    homepage = "https://github.com/Fredolx/open-tv";
+    changelog = "https://github.com/Fredolx/open-tv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "open_tv";
+    maintainers = [ lib.maintainers.jannickr2j1 ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
