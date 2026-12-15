From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: init at 0.9.0
Date: Tue, 15 Dec 2026 09:07:24 +0000
Message-ID: <602699.patch.04a361f082ae@nixpkgs.nixlore.dev>
In-Reply-To: <602699@nixpkgs.nixlore.dev>
References: <602699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602699/commits/04a361f082ae7c8c7472e3b9001d45fa1ab46964
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-teams/package.nix | 82 +++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusty-teams/package.nix

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
new file mode 100644
index 000000000000..8ab45d3510e3
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  atk,
+  aws-lc,
+  cairo,
+  dbus,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libpulseaudio,
+  libxkbcommon,
+  pango,
+  sqlite,
+  vulkan-loader,
+  stdenv,
+  alsa-lib,
+  libx11,
+  libxcb,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rusty-teams";
+  version = "0.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "danieldaeschle";
+    repo = "rusty-teams";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jztwmEJ5G9Rjm7P5Da9j+4U5scy3JWdu75512jsoWZE=";
+  };
+
+  cargoHash = "sha256-+00qOx7zMWm9nVTZ8VEW97AgMPHni2DTihrdI3z+fec=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    atk
+    aws-lc
+    cairo
+    dbus
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libpulseaudio
+    libxkbcommon
+    pango
+    sqlite
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libx11
+    libxcb
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A fast, native Microsoft Teams chat client";
+    homepage = "https://github.com/danieldaeschle/rusty-teams";
+    changelog = "https://github.com/danieldaeschle/rusty-teams/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rusty-teams";
+  };
+})
