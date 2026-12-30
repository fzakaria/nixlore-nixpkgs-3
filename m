From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlrc: init
Date: Wed, 30 Dec 2026 19:41:41 +0000
Message-ID: <609547.patch.a863518a326e@nixpkgs.nixlore.dev>
In-Reply-To: <609547@nixpkgs.nixlore.dev>
References: <609547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609547/commits/a863518a326e92e8a30003617bae604903ac2b4e
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/tlrc.nix               | 64 +++++++++++++++++++
 3 files changed, 67 insertions(+)
 create mode 100644 nixos/modules/programs/tlrc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7fa59c511a97..e81ad47bed87 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [w3m](https://git.sr.ht/~rkta/w3m), a text-mode web browser. Available as [programs.w3m](#opt-programs.w3m.enable).
 
+- [tlrc](https://github.com/tldr-pages/tlrc), an official tldr client written in Rust. Available as [programs.tlrc](#opt-programs.tlrc.enable).
+
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
 - [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..c03a97a85913 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -355,6 +355,7 @@
   ./programs/throne.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
+  ./programs/tlrc.nix
   ./programs/tmux.nix
   ./programs/traceroute.nix
   ./programs/trippy.nix
diff --git a/nixos/modules/programs/tlrc.nix b/nixos/modules/programs/tlrc.nix
new file mode 100644
index 000000000000..0fc5c7443336
--- /dev/null
+++ b/nixos/modules/programs/tlrc.nix
@@ -0,0 +1,64 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.tlrc;
+  format = pkgs.formats.toml { };
+  configFile = format.generate "tlrc.toml" cfg.settings;
+in
+{
+  options.programs.tlrc = {
+    enable = lib.mkEnableOption "tlrc, an official tldr client written in Rust";
+
+    package = lib.mkPackageOption pkgs "tlrc" { };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      example = {
+        output = {
+          show_title = false;
+          compact = true;
+        };
+      };
+      description = ''
+        Configuration written to `tlrc.toml`.
+        See <https://tldr.sh/tlrc/configuration.html> for supported options.
+      '';
+    };
+
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      visible = false;
+      description = "The configured tlrc package.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.tlrc.finalPackage =
+      if cfg.settings != { } then
+        pkgs.symlinkJoin {
+          name = "${lib.getName cfg.package}-configured-${lib.getVersion cfg.package}";
+          paths = [ cfg.package ];
+          nativeBuildInputs = [ pkgs.makeWrapper ];
+          preferLocalBuild = true;
+          postBuild = ''
+            rm $out/bin/tldr
+            makeWrapper ${lib.getExe' cfg.package "tldr"} $out/bin/tldr \
+              --inherit-argv0 \
+              --add-flags ${lib.escapeShellArg "--config ${configFile}"}
+          '';
+          inherit (cfg.package) meta;
+        }
+      else
+        cfg.package;
+
+    environment.systemPackages = [ cfg.finalPackage ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ greyxp1 ];
+}
