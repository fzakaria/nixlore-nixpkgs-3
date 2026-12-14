From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] phosh-antispam: init at 3.5
Date: Mon, 14 Dec 2026 21:28:53 +0000
Message-ID: <602501.patch.c7965c5839b8@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c7965c5839b84275a2e28b8c14c3e8c46abfeb51
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212853.odvBUrEnXZ1X3kiPzZu4Je-UKfHy_eLNluJs-ot0QdM@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh-antispam/package.nix | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-antispam/package.nix

diff --git a/pkgs/by-name/ph/phosh-antispam/package.nix b/pkgs/by-name/ph/phosh-antispam/package.nix
new file mode 100644
index 000000000000..cc9fb81d0cc6
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-antispam/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  appstream-glib,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-antispam";
+  version = "3.5";
+
+  src = fetchFromGitLab {
+    owner = "kop316";
+    repo = "phosh-antispam";
+    tag = finalAttrs.version;
+    hash = "sha256-tyhOmgWDXXZHmGbaGcRLjVdsXITBpRVJ2GoAMJR8mss=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gettext
+    gtk4
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Anti-spam program designed to work with Phosh";
+    homepage = "https://gitlab.com/kop316/phosh-antispam";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
