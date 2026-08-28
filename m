From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: warn about deprecated activation scripts
Date: Fri, 28 Aug 2026 09:28:38 +0000
Message-ID: <557322.patch.034c17d40480@nixpkgs.nixlore.dev>
In-Reply-To: <557322@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322/commits/034c17d404805d1af09e6b5a65c72ae708435563
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Activation scripts are deprecated, see #475305. Warn about any
non-empty script in system.activationScripts that is not on the
exemption list of scripts still defined by NixOS itself.
---
 ci/OWNERS                                     |  1 +
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/module-list.nix                 |  1 +
 .../restrict-activation-scripts.nix           | 44 +++++++++++++++++++
 4 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/system/activation/restrict-activation-scripts.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..94a0c1eb4a97 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -118,6 +118,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /nixos/lib/eval-config.nix                            @infinisil
 /nixos/modules/misc/ids.nix                           @R-VdP
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
+/nixos/modules/system/activation/restrict-activation-scripts.nix @R-VdP
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
 
 # NixOS Render Docs
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..c2aff9f28451 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -120,6 +120,9 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- Activation scripts (`system.activationScripts`) are deprecated and now emit a warning.
+  See [Replacing activationScripts](https://wiki.nixos.org/wiki/Replacing_activationScripts) on the wiki for alternatives and [the tracking issue](https://github.com/NixOS/nixpkgs/issues/475305) for the migration status.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad63f112bda1..84e023527699 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2010,6 +2010,7 @@
   ./system/activation/bootspec.nix
   ./system/activation/nixos-init.nix
   ./system/activation/pre-switch-check.nix
+  ./system/activation/restrict-activation-scripts.nix
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/top-level.nix
diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
new file mode 100644
index 000000000000..83f9a155d6f1
--- /dev/null
+++ b/nixos/modules/system/activation/restrict-activation-scripts.nix
@@ -0,0 +1,44 @@
+# Activation scripts are deprecated, see
+# https://github.com/NixOS/nixpkgs/issues/475305
+#
+# This module warns about any activation script that is not on the
+# exemption list below. The list contains the scripts that are still
+# defined by NixOS itself, it should only ever shrink. Do NOT add new
+# entries, add a systemd unit instead.
+#
+# The warning will eventually become an assertion.
+{ config, lib, ... }:
+
+let
+  exemptions = [
+    "binsh"
+    "etc"
+    "modprobe"
+    "specialfs"
+    "udevd"
+    "users"
+    "usrbinenv"
+  ];
+
+  scriptText = value: if lib.isString value then value else value.text;
+
+  offenders = lib.attrNames (
+    lib.filterAttrs (name: value: !(lib.elem name exemptions) && scriptText value != "") (
+      lib.removeAttrs config.system.activationScripts [ "script" ]
+    )
+  );
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  config = {
+    warnings = lib.optional (offenders != [ ]) ''
+      Activation scripts are deprecated and will be removed soon.
+      See https://wiki.nixos.org/wiki/Replacing_activationScripts for alternatives
+      and https://github.com/NixOS/nixpkgs/issues/475305 for the tracking issue.
+      The following activation scripts are defined:
+      ${lib.concatMapStringsSep "\n" (name: "- system.activationScripts.${name}") offenders}
+    '';
+  };
+}
