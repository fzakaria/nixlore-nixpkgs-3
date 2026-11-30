From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushellPlugins.dbus: 0.14.0 -> 0-unstable-2026-12-05
Date: Mon, 30 Nov 2026 11:29:31 +0000
Message-ID: <595518.patch.f1226b41b417@nixpkgs.nixlore.dev>
In-Reply-To: <595518@nixpkgs.nixlore.dev>
References: <595518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595518/commits/f1226b41b4176cd0bbe2010af57670b18d259289
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 .../nu/nushell/plugins/dbus/package.nix       | 37 ++++++++++---------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/dbus/package.nix b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
index 16acc15008d9..726b715067a3 100644
--- a/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
@@ -3,38 +3,41 @@
   lib,
   rustPlatform,
   pkg-config,
-  nix-update-script,
-  fetchFromGitHub,
+  xdg-utils-nu,
   dbus,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_dbus";
-  version = "0.14.0";
+  inherit (xdg-utils-nu)
+    version
+    src
+    cargoDeps
+    ;
 
-  src = fetchFromGitHub {
-    owner = "devyn";
-    repo = "nu_plugin_dbus";
-    tag = finalAttrs.version;
-    hash = "sha256-Ga+1zFwS/v+3iKVEz7TFmJjyBW/gq6leHeyH2vjawto=";
-  };
+  sourceRoot = "${finalAttrs.src.name}/plugins";
 
-  cargoHash = "sha256-7pD5LA1ytO7VqFnHwgf7vW9eS3olnZBgdsj+rmcHkbU=";
+  cargoBuildFlags = [
+    "-p"
+    "nu_plugin_dbus"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "nu_plugin_dbus"
+  ];
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
   buildInputs = [ dbus ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Nushell plugin for communicating with D-Bus";
     mainProgram = "nu_plugin_dbus";
-    homepage = "https://github.com/devyn/nu_plugin_dbus";
+    homepage = "https://github.com/manic-systems/xdg-utils.nu";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aftix ];
+    maintainers = with lib.maintainers; [
+      aftix
+      qweered
+    ];
     platforms = lib.platforms.linux;
-    # "Plugin `dbus` is compiled for nushell version 0.101.0, which is not
-    # compatible with version 0.115.1"
-    broken = true;
   };
 })
