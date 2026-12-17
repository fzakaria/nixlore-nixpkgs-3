From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cellbroadcastd: init at 0.0.3
Date: Thu, 17 Dec 2026 18:44:29 +0000
Message-ID: <603880.patch.c054b09f6130@nixpkgs.nixlore.dev>
In-Reply-To: <603880@nixpkgs.nixlore.dev>
References: <603880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603880/commits/c054b09f6130f9b2e2286f08a28a8f80939ee0e0
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/ce/cellbroadcastd/package.nix | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ce/cellbroadcastd/package.nix

diff --git a/pkgs/by-name/ce/cellbroadcastd/package.nix b/pkgs/by-name/ce/cellbroadcastd/package.nix
new file mode 100644
index 000000000000..244ae274ff6d
--- /dev/null
+++ b/pkgs/by-name/ce/cellbroadcastd/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gobject-introspection,
+  wrapGAppsNoGuiHook,
+  glib,
+  gmobile,
+  modemmanager,
+  mobile-broadband-provider-info,
+  dbus,
+  nix-update-script,
+}:
+
+let
+  # Derived from subprojects/gvdb.wrap
+  gvdb = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gvdb";
+    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
+    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cellbroadcastd";
+  version = "0.0.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "devrtz";
+    repo = "cellbroadcastd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QMx/E631aWJIwvRDbzyrO9K+7xdd54ZbiE4Eoune3Co=";
+  };
+
+  postPatch = ''
+    cp -r ${gvdb} subprojects/gvdb
+    chmod -R u+w subprojects/gvdb
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    gobject-introspection
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    glib
+    gmobile
+    modemmanager
+    mobile-broadband-provider-info
+  ];
+
+  nativeCheckInputs = [ dbus ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cell broadcast daemon for mobile Linux";
+    homepage = "https://gitlab.freedesktop.org/devrtz/cellbroadcastd";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ phodina ];
+    mainProgram = "cbcli";
+    platforms = lib.platforms.linux;
+  };
+})
