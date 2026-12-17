From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phosh-antispam: init at 3.5
Date: Thu, 17 Dec 2026 12:18:02 +0000
Message-ID: <603660.patch.83a5d0f8e215@nixpkgs.nixlore.dev>
In-Reply-To: <603660@nixpkgs.nixlore.dev>
References: <603660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603660/commits/83a5d0f8e215cf06d215837ee943886d39f9f367
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/ph/phosh-antispam/package.nix | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-antispam/package.nix

diff --git a/pkgs/by-name/ph/phosh-antispam/package.nix b/pkgs/by-name/ph/phosh-antispam/package.nix
new file mode 100644
index 000000000000..c387746b62c9
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-antispam/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  appstream-glib,
+  libxml2,
+  gtk4,
+  libadwaita,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-antispam";
+  version = "3.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "kop316";
+    repo = "phosh-antispam";
+    tag = finalAttrs.version;
+    hash = "sha256-tyhOmgWDXXZHmGbaGcRLjVdsXITBpRVJ2GoAMJR8mss=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    wrapGAppsHook4
+    desktop-file-utils
+    appstream-glib
+    libxml2
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Call antispam daemon and preferences app for Phosh";
+    homepage = "https://gitlab.com/kop316/phosh-antispam";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "phosh-antispam";
+  };
+})
