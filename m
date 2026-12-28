From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-software-center: init at 0.5.1
Date: Mon, 28 Dec 2026 11:53:54 +0000
Message-ID: <608437.patch.61542b35fb59@nixpkgs.nixlore.dev>
In-Reply-To: <608437@nixpkgs.nixlore.dev>
References: <608437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608437/commits/61542b35fb59bf832669dfa4b5404539374ea204
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228115354.Dwsle4JYDtqs7jrKn97x7JwkuH2BOKoNf6RkD_NURr8@z>

---
 .../ni/nix-software-center/package.nix        | 121 ++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-software-center/package.nix

diff --git a/pkgs/by-name/ni/nix-software-center/package.nix b/pkgs/by-name/ni/nix-software-center/package.nix
new file mode 100644
index 000000000000..0bba9dbd8bd1
--- /dev/null
+++ b/pkgs/by-name/ni/nix-software-center/package.nix
@@ -0,0 +1,121 @@
+{
+  adwaita-icon-theme,
+  appstream,
+  aws-lc,
+  cargo,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  gettext,
+  glib,
+  gnome-console,
+  gtk3,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  librsvg,
+  meson,
+  nix-update-script,
+  nixos-appstream-data,
+  ninja,
+  openssl,
+  pkg-config,
+  polkit,
+  rustPlatform,
+  rustc,
+  sqlite,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-software-center";
+  version = "0.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xinux-org";
+    repo = "software-center";
+    tag = finalAttrs.version;
+    hash = "sha256-eg9IgoRTlb1xe7WOGxCv+/CalTLU9JBh7vIdoU6JKM4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Zl+W0e0vt9kLgh3CK8YHttVwzXdof6jJRdolbR6GRU8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream
+    cargo
+    desktop-file-utils
+    gettext
+    glib
+    gtk4
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    adwaita-icon-theme
+    aws-lc
+    gdk-pixbuf
+    glib
+    gtk4
+    gtksourceview5
+    libadwaita
+    librsvg
+    openssl
+    polkit
+    sqlite
+  ];
+
+  postPatch = ''
+    substituteInPlace src/lib.rs \
+      --replace-fail "./result/share/app-info" "${nixos-appstream-data}/share/app-info"
+
+    # appstream 1.2 uses --no-net rather than the upstream --nonet spelling.
+    substituteInPlace data/meson.build \
+      --replace-fail "--nonet" "--no-net"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${
+        lib.makeBinPath [
+          gtk3
+          sqlite
+          gnome-console
+        ]
+      }"
+    )
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Software center for Nix built with GTK4 and libadwaita";
+    homepage = "https://github.com/xinux-org/software-center";
+    changelog = "https://github.com/xinux-org/software-center/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc-by-40
+      cc0
+    ];
+    maintainers = with lib.maintainers; [
+      bahrom04
+      rachalaraj
+    ];
+    mainProgram = "nix-software-center";
+    platforms = lib.platforms.linux;
+  };
+})
