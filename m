From: "matoruru" <matoruru@shgt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim module: init at 0.3.4
Date: Mon, 10 Jun 2019 08:53:58 +0000
Message-ID: <62938.patch.01143e41c699@nixpkgs.nixlore.dev>
In-Reply-To: <62938@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938/commits/01143e41c699e045daeba04477249ff13d965848
X-GitHub-Login: matoruru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for this change is that a option to set default editor to neovim(nvim) did not exist.
---
 maintainers/maintainer-list.nix   |  5 +++++
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/programs/neovim.nix | 26 ++++++++++++++++++++++++++
 3 files changed, 32 insertions(+)
 create mode 100644 nixos/modules/programs/neovim.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 91f5f7c26f14..db2f59aee19e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3099,6 +3099,11 @@
     github = "matklad";
     name = "matklad";
   };
+  matoruru = {
+    email = "nixos@shgt.jp";
+    github = "matoruru";
+    name = "Tomoki Shigeta";
+  };
   matthewbauer = {
     email = "mjbauer95@gmail.com";
     github = "matthewbauer";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f0d0027f60ea..64e4b89a78f2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -116,6 +116,7 @@
   ./programs/mininet.nix
   ./programs/mtr.nix
   ./programs/nano.nix
+  ./programs/neovim.nix
   ./programs/nm-applet.nix
   ./programs/npm.nix
   ./programs/oblogout.nix
diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
new file mode 100644
index 000000000000..01f9bb6dbcac
--- /dev/null
+++ b/nixos/modules/programs/neovim.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.neovim;
+
+in {
+  meta.maintainers = [ maintainers.matoruru ];
+
+  options.programs.neovim = {
+    defaultEditor = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        When enabled, installs neovim(nvim) and configures neovim(nvim) to be the default editor
+        using the EDITOR environment variable.
+      '';
+    };
+  };
+
+  config = mkIf cfg.defaultEditor {
+    environment.systemPackages = [ pkgs.neovim ];
+    environment.variables = { EDITOR = mkOverride 900 "nvim"; };
+  };
+}
