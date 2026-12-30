From: "Oto" <80453846+ntrop6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shiori-rpc: init at 3.4.0
Date: Wed, 30 Dec 2026 14:35:15 +0000
Message-ID: <609457.patch.0584c65de4e3@nixpkgs.nixlore.dev>
In-Reply-To: <609457@nixpkgs.nixlore.dev>
References: <609457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609457/commits/0584c65de4e33844b57b5ce9bece1af5b233781b
X-GitHub-Login: ntrop6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shiori-rpc/package.nix | 94 ++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/sh/shiori-rpc/package.nix

diff --git a/pkgs/by-name/sh/shiori-rpc/package.nix b/pkgs/by-name/sh/shiori-rpc/package.nix
new file mode 100644
index 000000000000..9c0647040ec2
--- /dev/null
+++ b/pkgs/by-name/sh/shiori-rpc/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  copyDesktopItems,
+  webkitgtk_4_1,
+  libayatana-appindicator,
+  aws-lc,
+  glib,
+  xdg-utils,
+  ffmpeg,
+  wl-clipboard,
+  xclip,
+  gpu-screen-recorder,
+  procps,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shiori-rpc";
+  version = "3.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lennmoe";
+    repo = "shiori";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NjrCa+zuaONmaR6+4ExjtSQRC9WM+etTiqQlBIUe+2M=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoHash = "sha256-ApVm7aKBbJYeWOCCox6bxtuPkIIafifDazl0T0rIpw4=";
+  buildFeatures = [ "tauri/custom-protocol" ];
+
+  env.CARGO_PROFILE_RELEASE_LTO = "off";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    aws-lc
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "moe.lenn.shiori";
+      desktopName = "Shiori RPC";
+      exec = "shiori-rpc";
+      icon = "moe.lenn.shiori";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  postInstall = ''
+    mv $out/bin/shiori $out/bin/shiori-rpc
+    install -Dm644 src-tauri/icons/icon.png \
+      $out/share/icons/hicolor/512x512/apps/moe.lenn.shiori.png
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+      --suffix PATH : ${
+        lib.makeBinPath [
+          glib
+          xdg-utils
+          ffmpeg
+          wl-clipboard
+          xclip
+          gpu-screen-recorder
+          procps
+        ]
+      }
+    )
+  '';
+
+  meta = {
+    description = "Track visual novel reading and share activity via Discord Rich Presence";
+    homepage = "https://github.com/lennmoe/shiori";
+    changelog = "https://github.com/lennmoe/shiori/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.otoka ];
+    mainProgram = "shiori-rpc";
+    platforms = lib.platforms.linux;
+  };
+})
