From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cameractrl: init at 1.0
Date: Mon, 14 Dec 2026 21:29:00 +0000
Message-ID: <602501.patch.d44fb2254af4@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/d44fb2254af4380cf6fafa314f3b960879f31862
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212900.RJMCQOab03jWv7F9tzWuwjTazAfmXDaQz5wnxJX1eqE@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ca/cameractrl/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ca/cameractrl/package.nix

diff --git a/pkgs/by-name/ca/cameractrl/package.nix b/pkgs/by-name/ca/cameractrl/package.nix
new file mode 100644
index 000000000000..d4efbb757535
--- /dev/null
+++ b/pkgs/by-name/ca/cameractrl/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  wrapGAppsHook4,
+  appstream,
+  blueprint-compiler,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+  libadwaita,
+  libgudev,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cameractrl";
+  version = "1.0";
+
+  src = fetchFromGitLab {
+    owner = "NekoCWD";
+    repo = "cameractrl";
+    tag = finalAttrs.version;
+    hash = "sha256-a+r4zmTMbBrhAB3WRHHXk1iz4ER/DNvH7XeDxxXbryI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    glib
+    gtk4
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+    libgudev
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Manual focus control overlay for Phosh";
+    homepage = "https://gitlab.com/NekoCWD/cameractrl";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "cameractrl";
+  };
+})
