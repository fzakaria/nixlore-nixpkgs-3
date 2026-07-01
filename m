From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/jujutsu: init
Date: Wed, 01 Jul 2026 00:20:53 +0000
Message-ID: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
In-Reply-To: <537239@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239/commits/299d9bd21bdd1245266041cfe0b6cff928973a78
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/jujutsu.nix            | 56 +++++++++++++++++++
 3 files changed, 59 insertions(+)
 create mode 100644 nixos/modules/programs/jujutsu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..6864617e5c5c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Jujutsu](https://github.com/jj-vcs/jj), a Git-compatible VCS which focuses on ease-of-use and powerful history rewriting. Available as [programs.jujutsu](#opt-programs.jujutsu.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..33b5e10f0b0b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -261,6 +261,7 @@
   ./programs/jai-jail.nix
   ./programs/java.nix
   ./programs/joycond-cemuhook.nix
+  ./programs/jujutsu.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
   ./programs/kbdlight.nix
diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
new file mode 100644
index 000000000000..6e80fcb66de1
--- /dev/null
+++ b/nixos/modules/programs/jujutsu.nix
@@ -0,0 +1,56 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.jujutsu;
+  tomlFormat = pkgs.formats.toml { };
+
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+
+  inherit (lib.types)
+    submodule
+    nullOr
+    either
+    str
+    listOf
+    ;
+
+in
+{
+  meta.maintainers = pkgs.jujutsu.meta.maintainers;
+
+  options.programs.jujutsu = {
+    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";
+
+    settings = mkOption {
+      type = submodule {
+        freeformType = tomlFormat.type;
+      };
+
+      default = { };
+      description = ''
+        Generates the system-wide config.toml file, located at {file}`/etc/jj/config.toml`.
+        Refer to <https://docs.jj-vcs.dev/latest/config> for details on supported values.
+      '';
+    };
+
+    package = mkPackageOption pkgs "jujutsu" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      etc."jj/config.toml".source = tomlFormat.generate "jujutsu-config.toml" cfg.settings;
+    };
+  };
+}
