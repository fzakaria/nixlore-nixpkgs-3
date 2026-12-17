From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phosh-tour: init at 0.59.0
Date: Thu, 17 Dec 2026 16:46:58 +0000
Message-ID: <603835.patch.3b571e4ba880@nixpkgs.nixlore.dev>
In-Reply-To: <603835@nixpkgs.nixlore.dev>
References: <603835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603835/commits/3b571e4ba8809a95396e2e7d2995722e2fa5c086
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/ph/phosh-tour/package.nix | 60 ++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-tour/package.nix

diff --git a/pkgs/by-name/ph/phosh-tour/package.nix b/pkgs/by-name/ph/phosh-tour/package.nix
new file mode 100644
index 000000000000..2b8952d3f0d5
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-tour/package.nix
@@ -0,0 +1,60 @@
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
+  glib,
+  gtk4,
+  libadwaita,
+  gmobile,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-tour";
+  version = "0.59.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "Phosh";
+    repo = "phosh-tour";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RIRyDfK0ieiyt9GNoATfjNBCqTXnttYleioQ5tHYb4Y=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    wrapGAppsHook4
+    desktop-file-utils
+    appstream-glib
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    gmobile
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Greeter style first-time user tutorial for Phosh";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-tour";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "phosh-tour";
+  };
+})
