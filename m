From: "Maxim" <palshin.maxim.alekseevich@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nyaterm: init at 2.1.0
Date: Tue, 08 Dec 2026 03:55:06 +0000
Message-ID: <599059.patch.49837cc3fc8c@nixpkgs.nixlore.dev>
In-Reply-To: <599059@nixpkgs.nixlore.dev>
References: <599059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599059/commits/49837cc3fc8ce2358d14b327e3b27c8dfa27a119
X-GitHub-Login: maxim-palshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208035506.OMx7jWf0v1908tkroPSGHlxG4WVF5qOhsXbfkg6AkE8@z>

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ny/nyaterm/package.nix | 125 ++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/ny/nyaterm/package.nix

diff --git a/pkgs/by-name/ny/nyaterm/package.nix b/pkgs/by-name/ny/nyaterm/package.nix
new file mode 100644
index 000000000000..e07e563c6995
--- /dev/null
+++ b/pkgs/by-name/ny/nyaterm/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  aws-lc,
+  cmake,
+  copyDesktopItems,
+  dbus,
+  fontconfig,
+  freetype,
+  gtk3,
+  libayatana-appindicator,
+  libx11,
+  libxcb,
+  libxext,
+  libxkbcommon,
+  makeDesktopItem,
+  openssl,
+  pkg-config,
+  udev,
+  vulkan-loader,
+  wayland,
+  wrapGAppsHook3,
+  xdg-utils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nyaterm";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nyakang";
+    repo = "nyaterm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XbUy5A3voZKWaC0ehg4+S/78wIfw8ovwvOJ65hFk4o0=";
+  };
+
+  cargoHash = "sha256-pOGJdOcezljhAzKHkbEDdPvQU9HE4YX6hskMzzWLlTo=";
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    aws-lc
+    dbus
+    fontconfig
+    freetype
+    gtk3
+    libayatana-appindicator
+    libx11
+    libxcb
+    libxext
+    libxkbcommon
+    openssl
+    udev
+    wayland
+  ];
+
+  # Updates are managed by Nix.
+  env.NYATERM_PACKAGE_MANAGER = "nix";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "nyaterm";
+      desktopName = "NyaTerm";
+      comment = finalAttrs.meta.description;
+      exec = "nyaterm %U";
+      icon = "nyaterm";
+      categories = [
+        "System"
+        "TerminalEmulator"
+      ];
+      mimeTypes = [
+        "x-scheme-handler/nyaterm"
+        "x-scheme-handler/ssh"
+        "x-scheme-handler/telnet"
+      ];
+      startupWMClass = "nyaterm";
+    })
+  ];
+
+  postInstall = ''
+    for size in 32 64 128 256 512; do
+      dimensions="$size"x"$size"
+      install -Dm644 "crates/nyaterm-app/resources/icons/$dimensions.png" \
+        "$out/share/icons/hicolor/$dimensions/apps/nyaterm.png"
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libayatana-appindicator
+          libxkbcommon
+          vulkan-loader
+          wayland
+        ]
+      }"
+    )
+  '';
+
+  # Some workspace tests need a graphical session or network services.
+  doCheck = false;
+
+  meta = {
+    description = "GPU-accelerated SSH client and terminal workspace";
+    homepage = "https://nyaterm.app";
+    changelog = "https://github.com/nyakang/nyaterm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.maxim-palshin ];
+    mainProgram = "nyaterm";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
