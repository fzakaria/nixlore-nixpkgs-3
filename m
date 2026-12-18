From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] vault-tasks: 0.13.0 -> 2.0.4, rename to vault-tasks-tui
Date: Fri, 18 Dec 2026 23:02:45 +0000
Message-ID: <604439.patch.c5b3549ffbb5@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/c5b3549ffbb5ad68118210f7d8d5ef45cf644cda
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-tasks-tui/package.nix | 65 +++++++++++++++++++++
 pkgs/by-name/va/vault-tasks/package.nix     | 64 --------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 66 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/va/vault-tasks-tui/package.nix
 delete mode 100644 pkgs/by-name/va/vault-tasks/package.nix

diff --git a/pkgs/by-name/va/vault-tasks-tui/package.nix b/pkgs/by-name/va/vault-tasks-tui/package.nix
new file mode 100644
index 000000000000..829c78516404
--- /dev/null
+++ b/pkgs/by-name/va/vault-tasks-tui/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  buildPackages,
+  installShellFiles,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vault-tasks-tui";
+  version = "2.0.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "louis-thevenet";
+    repo = "vault-tasks";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pDDhrF3HXr+jaC8+ZutXYtY4wDbZv2i400Y54mKhXCs=";
+  };
+
+  cargoHash = "sha256-DpSFP5tt3dWpGK0Cdz3Xy9QcQU258RieDXb0DNGrqTI=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    install -Dm444 desktop/vault-tasks-tui.desktop -t $out/share/applications
+  ''
+  + (
+    let
+      vault-tasks-tui =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.vault-tasks-tui;
+    in
+    ''
+      # vault-tasks-tui tries to load a config file from ~/.config/ before generating completions
+      export HOME="$(mktemp -d)"
+
+      installShellCompletion --cmd vault-tasks-tui \
+        --bash <(${vault-tasks-tui}/bin/vault-tasks-tui generate-completions bash) \
+        --fish <(${vault-tasks-tui}/bin/vault-tasks-tui generate-completions fish) \
+        --zsh <(${vault-tasks-tui}/bin/vault-tasks-tui generate-completions zsh)
+    ''
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI Markdown Task Manager";
+    longDescription = ''
+      vault-tasks-tui is a TUI Markdown task manager.
+      It will parse any Markdown file or vault and display the tasks it contains.
+    '';
+    homepage = "https://github.com/louis-thevenet/vault-tasks";
+    license = lib.licenses.mit;
+    mainProgram = "vault-tasks-tui";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+})
diff --git a/pkgs/by-name/va/vault-tasks/package.nix b/pkgs/by-name/va/vault-tasks/package.nix
deleted file mode 100644
index 3fbe4a5a4533..000000000000
--- a/pkgs/by-name/va/vault-tasks/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  stdenv,
-  buildPackages,
-  installShellFiles,
-  nix-update-script,
-}:
-let
-  version = "0.13.0";
-in
-rustPlatform.buildRustPackage {
-  pname = "vault-tasks";
-  inherit version;
-  src = fetchFromGitHub {
-    owner = "louis-thevenet";
-    repo = "vault-tasks";
-    rev = "v${version}";
-    hash = "sha256-XWeY2l82n51O4/LKPOJZOXf7PCRPOUshFg832iDvmuA=";
-  };
-
-  cargoHash = "sha256-znc2oKpovsXyrUhKvBVMorv7yWM39xNgaNDiq/5I6Dg=";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = ''
-    install -Dm444 desktop/vault-tasks.desktop -t $out/share/applications
-  ''
-  + (
-    let
-      vault-tasks =
-        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
-          placeholder "out"
-        else
-          buildPackages.vault-tasks;
-    in
-    ''
-      # vault-tasks tries to load a config file from ~/.config/ before generating completions
-      export HOME="$(mktemp -d)"
-
-      installShellCompletion --cmd vault-tasks \
-        --bash <(${vault-tasks}/bin/vault-tasks generate-completions bash) \
-        --fish <(${vault-tasks}/bin/vault-tasks generate-completions fish) \
-        --zsh <(${vault-tasks}/bin/vault-tasks generate-completions zsh)
-    ''
-  );
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "TUI Markdown Task Manager";
-    longDescription = ''
-      vault-tasks is a TUI Markdown task manager.
-      It will parse any Markdown file or vault and display the tasks it contains.
-    '';
-    homepage = "https://github.com/louis-thevenet/vault-tasks";
-    license = lib.licenses.mit;
-    mainProgram = "vault-tasks";
-    maintainers = with lib.maintainers; [ louis-thevenet ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b5b3c330cc3f..ff63e970d487 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2987,6 +2987,7 @@ mapAliases {
   varnish80Packages = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
   varnish = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
   varnishPackages = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
+  vault-tasks = warnAlias "'vault-tasks' has been renamed to 'vault-tasks-tui'" vault-tasks-tui; # Added 2026-12-26
   vaults = throw "'vaults' has been removed as it depends on 'fuse2', which is deprecated and no longer available in Nixpkgs."; # Added 2026-07-12
   vaultwarden-vault = throw "'vaultwarden-vault' has been renamed to/replaced by 'vaultwarden.webvault'"; # Converted to throw 2025-10-27
   vazir-fonts = throw "'vazir-fonts' has been renamed to 'vazirmatn'"; # Added 2026-06-15
