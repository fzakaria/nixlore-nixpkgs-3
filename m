From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Mon, 21 Sep 2026 04:04:17 +0000
Message-ID: <565408.patch.c8411f0948a7@nixpkgs.nixlore.dev>
In-Reply-To: <565408@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408/commits/c8411f0948a7db1f15fd453c87279dcbb5b5cd9f
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1Password desktop app ships an MCP server binary
(share/1password/1password-mcp) for the 1Password Environments feature.
Its IPC relay verifies connecting peers via SO_PEERCRED and requires the
peer's effective GID to be the `onepassword-mcp` group, which must be in
the user range (GID >= 1000).

Upstream's install script creates this group and installs the binary as
root:onepassword-mcp mode 2755 (setgid). The Nix store can't do either,
so create the group (with a preallocated GID, like the existing
onepassword/onepassword-cli entries) and expose the binary through a
world-executable setgid wrapper, mirroring upstream's mode 2755. The new
`mcpServer.enable` option, on by default, gates both the group and the
wrapper.

The bundled binary needs no packaging changes: the package uses
autoPatchelfHook, which patches the interpreter and RUNPATH of every ELF
file in the output, including this one. The stable and beta channels both
ship it as `1password-mcp`.

Without this, MCP clients fail to authenticate with
"Rejecting MCP connection: Linux peer effective GID check failed".

Assisted-by: OpenCode (GLM-5.3 Flash)
Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 .../doc/manual/release-notes/rl-2705.section.md  |  4 ++++
 nixos/modules/misc/ids.nix                       |  1 +
 nixos/modules/programs/_1password-gui.nix        | 16 ++++++++++++++++
 3 files changed, 21 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..dc527866799c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -55,3 +55,7 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- [`programs._1password-gui`](#opt-programs._1password-gui.enable) creates the `onepassword-mcp` group and a setgid `1password-mcp` wrapper.
+  MCP clients can authenticate with the 1Password Environments MCP server bundled with the desktop app.
+  Set [`programs._1password-gui.mcpServer.enable`](#opt-programs._1password-gui.mcpServer.enable) to `false` to skip both.
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index c3c177983bbd..c0c0e316a312 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -733,6 +733,7 @@ in
 
       onepassword = 31001; # 1Password requires that its GID be larger than 1000
       onepassword-cli = 31002; # 1Password requires that its GID be larger than 1000
+      onepassword-mcp = 31003; # 1Password requires that its GID be larger than 1000
 
       users = 100;
       nixbld = 30000;
diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
index a27c67b488b3..4e4e1e4496ee 100644
--- a/nixos/modules/programs/_1password-gui.nix
+++ b/nixos/modules/programs/_1password-gui.nix
@@ -19,6 +19,10 @@ in
     programs._1password-gui = {
       enable = lib.mkEnableOption "the 1Password GUI application";
 
+      mcpServer.enable = lib.mkEnableOption "the 1Password Environments local MCP server" // {
+        default = true;
+      };
+
       customAllowedBrowsers = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
@@ -55,6 +59,11 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     users.groups.onepassword.gid = config.ids.gids.onepassword;
+    # 1password-mcp only accepts peers whose effective GID is the
+    # onepassword-mcp group, so mirror upstream's setgid install with a wrapper.
+    users.groups."onepassword-mcp" = lib.mkIf cfg.mcpServer.enable {
+      gid = config.ids.gids.onepassword-mcp;
+    };
 
     environment.etc."1password/custom_allowed_browsers" = lib.mkIf (cfg.customAllowedBrowsers != [ ]) {
       text = lib.concatStringsSep "\n" cfg.customAllowedBrowsers;
@@ -69,6 +78,13 @@ in
         setuid = false;
         setgid = true;
       };
+      "1password-mcp" = lib.mkIf cfg.mcpServer.enable {
+        source = "${cfg.package}/share/1password/1password-mcp";
+        owner = "root";
+        group = "onepassword-mcp";
+        setuid = false;
+        setgid = true;
+      };
     };
   };
 }
