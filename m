From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushellPlugins.xdg: init at 0-unstable-2026-12-05
Date: Mon, 30 Nov 2026 11:29:32 +0000
Message-ID: <595518.patch.3fd65e3f6d5d@nixpkgs.nixlore.dev>
In-Reply-To: <595518@nixpkgs.nixlore.dev>
References: <595518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595518/commits/3fd65e3f6d5d3ce772a5a7b9f9da43346c1b3af2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  1 +
 .../nu/nushell/plugins/xdg/package.nix        | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/xdg/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 6ae93796e060..eca799d49a2a 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -17,6 +17,7 @@
   query = callPackage ./query/package.nix { };
   skim = callPackage ./skim/package.nix { };
   units = callPackage ./units/package.nix { };
+  xdg = callPackage ./xdg/package.nix { };
 }
 // lib.optionalAttrs config.allowAliases {
   semver = throw "nushellPlugins.semver is EOL as starting with 0.114.0, nushell natively supports semver values."; # Added 2026-08-27
diff --git a/pkgs/by-name/nu/nushell/plugins/xdg/package.nix b/pkgs/by-name/nu/nushell/plugins/xdg/package.nix
new file mode 100644
index 000000000000..0f7a8c56fdde
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/xdg/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  xdg-utils-nu,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_xdg";
+  inherit (xdg-utils-nu)
+    version
+    src
+    cargoDeps
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/plugins";
+
+  cargoBuildFlags = [
+    "-p"
+    "nu_plugin_xdg"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "nu_plugin_xdg"
+    "-p"
+    "xdg-core"
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  meta = {
+    description = "Nushell plugin for XDG Desktop";
+    mainProgram = "nu_plugin_xdg";
+    homepage = "https://github.com/manic-systems/xdg-utils.nu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qweered ];
+    platforms = lib.platforms.linux;
+  };
+})
