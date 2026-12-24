From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast-plus: init at 0.27.2
Date: Thu, 24 Dec 2026 12:52:02 +0000
Message-ID: <606897.patch.da11f4590d2e@nixpkgs.nixlore.dev>
In-Reply-To: <606897@nixpkgs.nixlore.dev>
References: <606897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606897/commits/da11f4590d2ec53215ed0dbf8a1cc0801f1b3d2f
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapfast-plus/package.nix | 127 +++++++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/za/zapfast-plus/package.nix

diff --git a/pkgs/by-name/za/zapfast-plus/package.nix b/pkgs/by-name/za/zapfast-plus/package.nix
new file mode 100644
index 000000000000..208803a920f8
--- /dev/null
+++ b/pkgs/by-name/za/zapfast-plus/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  makeWrapper,
+  icnsify,
+  nix-update-script,
+  rcodesign,
+  openssl,
+  sqlcipher,
+  alsa-lib,
+  pipewire,
+  libGL,
+  libx11,
+  libxkbcommon,
+  wayland,
+  libxcursor,
+  libxi,
+  libxrandr,
+  liberation_ttf,
+  apple-sdk_15,
+}:
+
+let
+  runtimeLibraries = [
+    libxkbcommon
+    wayland
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage rec {
+  pname = "zapfast-plus";
+  version = "0.27.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lucasapolinarioo";
+    repo = "zapfast-plus";
+    tag = "v${version}";
+    hash = "sha256-BAur73Yf41E6vowBo+sdvod4xTTVCSn1lspY8UjoqVA=";
+  };
+
+  cargoHash = "sha256-ks8D4391yWOqnqaq1etkHCcwT7VGeBkv6wbZP8WejXE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rcodesign
+    icnsify
+  ];
+
+  buildInputs = [
+    openssl
+    sqlcipher
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    pipewire
+    libGL
+    libx11
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  env.ZAPFAST_TEST_RTL_FONT = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
+
+  cargoTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--lib"
+    "--bin"
+    "zapfast"
+    # skips "--test" "macos_menu", AppKit menus test fails in build sandbox
+  ];
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/zapfast \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      rcodesign sign "$out/Applications/ZapFast.app"
+    '';
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/applications/zapfast.desktop \
+        $out/share/applications/zapfast.desktop
+
+      install -Dm644 packaging/icons/zapfast.svg \
+        $out/share/icons/hicolor/scalable/apps/zapfast.svg
+
+      install -Dm644 packaging/flatpak/rocks.zapfast.ZapFast.metainfo.xml \
+        $out/share/metainfo/rocks.zapfast.ZapFast.metainfo.xml
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/ZapFast.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      cp "$out/bin/zapfast" "$app/MacOS/zapfast"
+      icnsify packaging/macos/icon-1024.png -o "$app/Resources/zapfast.icns"
+      substitute packaging/macos/Info.plist "$app/Info.plist" \
+        --replace-fail __VERSION__ "${version}"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Personal fork of ZapFast with GB-inspired privacy, productivity, media, status, and interface features";
+    homepage = "https://github.com/lucasapolinarioo/zapfast-plus";
+    changelog = "https://github.com/lucasapolinarioo/zapfast-plus/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sachin-sankar ];
+    mainProgram = "zapfast";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
