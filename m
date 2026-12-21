From: "Pdzly" <34943569+Pdzly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clamui: init at 0.6.2-unstable-2026-12-21
Date: Mon, 21 Dec 2026 11:41:15 +0000
Message-ID: <605463.patch.a87200e3a1ca@nixpkgs.nixlore.dev>
In-Reply-To: <605463@nixpkgs.nixlore.dev>
References: <605463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605463/commits/a87200e3a1ca847874f36b7652ca22319666e000
X-GitHub-Login: Pdzly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamui/package.nix | 141 +++++++++++++++++++++++++++++
 1 file changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/cl/clamui/package.nix

diff --git a/pkgs/by-name/cl/clamui/package.nix b/pkgs/by-name/cl/clamui/package.nix
new file mode 100644
index 000000000000..be8b61ec2df9
--- /dev/null
+++ b/pkgs/by-name/cl/clamui/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  nodejs,
+  pkg-config,
+  wrapGAppsHook3,
+  gettext,
+  dbus,
+  glib,
+  glib-networking,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
+  librsvg,
+  sqlite,
+  nix-update-script,
+  # NixOS provides the setuid pkexec wrapper here. ClamUI runs its privileged
+  # helper through it, so the path is baked in at build time.
+  pkexecPath ? "/run/wrappers/bin/pkexec",
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clamui";
+  version = "0.6.2-unstable-2026-12-21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "linx-systems";
+    repo = "clamui";
+    rev = "5d45dd29643b61501b05a334ae7fdb20d9476bf2";
+    hash = "sha256-M/o9cFGvfeYrfh7aSVjbAzbNEu/UQV9H3fDeT/Ea/5M=";
+  };
+
+  cargoHash = "sha256-a/M3GLSztwnmON3cra5JGlhX8L6q8FNkbOUQ20AAhPw=";
+
+  # Frontend dependencies come from the Yarn lockfile that Bun exports for
+  # the Flatpak build; it lists the native packages for x86_64 and aarch64.
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/desktop/yarn.lock";
+    hash = "sha256-rchNck5j7EG/s7Wl03q99WG5jXVi1JE4yTmKJL1BNQw=";
+  };
+  # The hook expects yarn.lock in the source root; it runs in desktop/ below.
+  dontYarnInstallDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    nodejs
+    pkg-config
+    wrapGAppsHook3
+    yarnConfigHook
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    glib-networking
+    gtk3
+    libsoup_3
+    librsvg
+    sqlite
+    webkitgtk_4_1
+  ];
+
+  # The GUI is built with the store paths of its own privileged helper and
+  # polkit policy, so it only ever runs the helper from this derivation.
+  env = {
+    CLAMUI_HELPER_PATH = "${placeholder "out"}/bin/clamui-apply-preferences";
+    CLAMUI_POLICY_PATH = "${placeholder "out"}/share/polkit-1/actions/io.github.linx_systems.ClamUI.policy";
+    CLAMUI_PKEXEC_PATH = pkexecPath;
+  };
+
+  postPatch = ''
+    substituteInPlace data/io.github.linx_systems.ClamUI.policy \
+      --replace-fail /usr/bin/clamui-apply-preferences "$out/bin/clamui-apply-preferences"
+  '';
+
+  postConfigure = ''
+    pushd desktop
+    yarnConfigHook
+    popd
+  '';
+
+  preBuild = ''
+    pushd desktop
+    node_modules/.bin/tsc --noEmit
+    node_modules/.bin/vite build
+    popd
+  '';
+
+  cargoBuildFlags = [
+    "--package"
+    "clamui"
+    "--package"
+    "clamui-core"
+    "--bin"
+    "clamui"
+    "--bin"
+    "clamui-scheduled-scan"
+    "--bin"
+    "clamui-apply-preferences"
+  ];
+
+  # The test suite calls host tools by their FHS paths (/usr/bin/chown and
+  # others), which the build sandbox does not have.
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 data/io.github.linx_systems.ClamUI.desktop -t $out/share/applications
+    install -Dm644 data/io.github.linx_systems.ClamUI.metainfo.xml -t $out/share/metainfo
+    install -Dm644 data/io.github.linx_systems.ClamUI.policy -t $out/share/polkit-1/actions
+    install -Dm644 icons/io.github.linx_systems.ClamUI.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm644 icons/io.github.linx_systems.ClamUI.png -t $out/share/icons/hicolor/128x128/apps
+  '';
+
+  # Only the GUI gets the GTK environment. The helper runs as root through
+  # pkexec and must stay the ELF binary the policy names.
+  dontWrapGApps = true;
+  postFixup = ''
+    wrapGApp $out/bin/clamui
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Desktop interface for the ClamAV antivirus tools";
+    homepage = "https://clamui.com";
+    changelog = "https://github.com/linx-systems/clamui/releases";
+    license = lib.licenses.mit;
+    mainProgram = "clamui";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = [ lib.maintainers.Pdzly ];
+  };
+})
