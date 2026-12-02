From: =?utf-8?q?Jes=C3=BAs_Pav=C3=B3n_Abi=C3=A1n?= <correo@jesuspavonabian.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/espeakup: init module
Date: Wed, 02 Dec 2026 13:44:39 +0000
Message-ID: <596609.patch.63125b5e5e9e@nixpkgs.nixlore.dev>
In-Reply-To: <596609@nixpkgs.nixlore.dev>
References: <596609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596609/commits/63125b5e5e9eb1bfa7c9554c68593a715b595102
X-GitHub-Login: jpavonabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CwBvX1xyoLfy4PFpWPJS5i
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/accessibility/espeakup.nix       | 55 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/espeakup.nix                      | 35 ++++++++++++
 5 files changed, 94 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/espeakup.nix
 create mode 100644 nixos/tests/espeakup.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..4e4ed69b3d54 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [espeakup](https://github.com/linux-speakup/espeakup), a connector between the in-kernel Speakup console screen reader and espeak-ng, giving spoken output on the virtual consoles. Available as [services.espeakup](#opt-services.espeakup.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..8bc79de571a2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -448,6 +448,7 @@
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
+  ./services/accessibility/espeakup.nix
   ./services/accessibility/orca.nix
   ./services/accessibility/speechd.nix
   ./services/admin/docuum.nix
diff --git a/nixos/modules/services/accessibility/espeakup.nix b/nixos/modules/services/accessibility/espeakup.nix
new file mode 100644
index 000000000000..07db4320cfbb
--- /dev/null
+++ b/nixos/modules/services/accessibility/espeakup.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.espeakup;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+in
+{
+  options.services.espeakup = {
+    enable = mkEnableOption "the espeakup console screen reader (Speakup with espeak-ng)";
+
+    package = mkPackageOption pkgs "espeakup" { };
+
+    defaultVoice = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "es";
+      description = ''
+        espeak-ng voice used at startup, as accepted by
+        {command}`espeak-ng --voices`. When `null`, espeakup uses the
+        espeak-ng default voice.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # Load the Speakup software synthesizer driver that espeakup talks to.
+    # This replaces the upstream unit's `ExecStartPre=modprobe speakup_soft`,
+    # which is cleared below because `modprobe` is not in systemd's search path.
+    boot.kernelModules = [ "speakup_soft" ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.services.espeakup = {
+      # `systemd.packages` ignores the `[Install]` section of upstream units.
+      wantedBy = [ "sound.target" ];
+      serviceConfig.ExecStartPre = [ "" ];
+      # The upstream unit passes `--default-voice=''${default_voice}`.
+      environment = mkIf (cfg.defaultVoice != null) {
+        default_voice = cfg.defaultVoice;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ jpavonabian ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..0ed13f0aa5be 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -631,6 +631,7 @@ in
   espanso = import ./espanso.nix {
     inherit lib runTest;
   };
+  espeakup = runTest ./espeakup.nix;
   esphome = runTest ./esphome.nix;
   etc = pkgsLinux.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/espeakup.nix b/nixos/tests/espeakup.nix
new file mode 100644
index 000000000000..5fd08e6cb7c9
--- /dev/null
+++ b/nixos/tests/espeakup.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+{
+  name = "espeakup";
+  meta.maintainers = with lib.maintainers; [ jpavonabian ];
+
+  nodes.machine = {
+    services.espeakup = {
+      enable = true;
+      defaultVoice = "es";
+    };
+
+    # espeak-ng needs an ALSA device to open. A dummy sound card also makes
+    # udev activate sound.target, which pulls in espeakup.service.
+    boot.kernelModules = [ "snd-dummy" ];
+  };
+
+  testScript = ''
+    import datetime as dt
+
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("speakup kernel side is loaded"):
+        machine.succeed("lsmod | grep -q '^speakup_soft'")
+        machine.succeed("test -c /dev/softsynth")
+
+    with subtest("espeakup is running and attached to speakup"):
+        machine.wait_for_unit("espeakup.service")
+        pid = machine.succeed("systemctl show -P MainPID espeakup.service").strip()
+        # espeakup prefers the Unicode device and falls back to the plain one.
+        machine.wait_until_succeeds(f"readlink /proc/{pid}/fd/* | grep -qE '^/dev/softsynthu?$'", timeout=dt.timedelta(seconds=30))
+
+    with subtest("defaultVoice is passed to espeakup"):
+        machine.succeed(f"tr '\\0' ' ' < /proc/{pid}/cmdline | grep -q -- '--default-voice=es'")
+  '';
+}
