From: "Henryk Paluch" <hpaluch@seznam.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce4-diskperf-plugin: first release: 2.8.1
Date: Tue, 29 Dec 2026 09:59:47 +0000
Message-ID: <608866.patch.af73833cca05@nixpkgs.nixlore.dev>
In-Reply-To: <608866@nixpkgs.nixlore.dev>
References: <608866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608866/commits/af73833cca05933dd3680e8ea6c70fee9578a701
X-GitHub-Login: hpaluch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095947.9J7rn3Gfs3WepXkpfbkkn_zRemCAXOHf19YlxCvjqxs@z>

---
 .../xf/xfce4-diskperf-plugin/package.nix      | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix

diff --git a/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix b/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix
new file mode 100644
index 000000000000..912c1a03ad67
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-diskperf-plugin";
+  version = "2.8.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-diskperf-plugin";
+    tag = "xfce4-diskperf-plugin-${finalAttrs.version}";
+    hash = "sha256-UtZI4fuDMPSJLVWMGqa0i2sxvgtlhz8OwLJ+12zejVs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-diskperf-plugin-"; };
+
+  meta = {
+    description = "Internet load speed plugin for Xfce4 panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-diskperf-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
