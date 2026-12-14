From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] phosh-antispam: init at 3.5
Date: Mon, 14 Dec 2026 21:28:53 +0000
Message-ID: <602501.patch.ed778a815964@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/ed778a8159640ea143a68eccfc380ac097589403
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212853.7AEfChh-QtmIW8VZwwZSSyvvOJYT-zWZ7TucASZ2CrA@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh-antispam/package.nix | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-antispam/package.nix

diff --git a/pkgs/by-name/ph/phosh-antispam/package.nix b/pkgs/by-name/ph/phosh-antispam/package.nix
new file mode 100644
index 000000000000..5a99e5368d33
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-antispam/package.nix
@@ -0,0 +1,59 @@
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
+  nix-update-script,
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
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Anti-spam program designed to work with Phosh";
+    homepage = "https://gitlab.com/kop316/phosh-antispam";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
