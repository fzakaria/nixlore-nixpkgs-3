From: "I.Sobir" <brutalsam90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sat, 28 Nov 2026 17:39:34 +0000
Message-ID: <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
In-Reply-To: <594651@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651/commits/4ffb4304ee9bbfeb28064cf4e0d289596c7c7cd4
X-GitHub-Login: brutalsam96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added two ux changes for limine config generation, one lets you choose
if you want extraEntries before actual values other lets you have Generations
unexpanded by default. Updated and rebased to also include rust rewrite
(limine-install-ng) with same options.
Updated based on suggestions, added normalization and cleaner descriptions.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 .../boot/loader/limine/limine-install.py      |  8 +++-
 .../system/boot/loader/limine/limine.nix      | 40 ++++++++++++++++++-
 nixos/tests/limine/default.nix                |  1 +
 nixos/tests/limine/menu-layout.nix            | 38 ++++++++++++++++++
 .../li/limine-install-ng/src/config.rs        | 13 ++++++
 .../li/limine-install-ng/src/install/conf.rs  | 17 ++++----
 .../by-name/li/limine-install-ng/src/tests.rs | 15 +++++++
 8 files changed, 123 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/limine/menu-layout.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..e076a1d4f580 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -156,6 +156,8 @@
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
+- The Limine boot menu layout can now be adjusted: {option}`boot.loader.limine.expandGenerations` controls whether the generation folders start expanded, and {option}`boot.loader.limine.extraEntriesPosition` can place {option}`boot.loader.limine.extraEntries` before the generation folders.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 3f3cb78ddaff..54e7165437f7 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -596,7 +596,8 @@ def install_bootloader() -> None:
         group_name = (
             "generations" if profile == "system" else f"profile '{profile}'"
         )
-        config_file += f"/+{config('distroName')} {group_name}\n"
+        expand = "+" if config("expandGenerations") else ""
+        config_file += f"/{expand}{config('distroName')} {group_name}\n"
 
         isFirst = True
 
@@ -613,12 +614,15 @@ def install_bootloader() -> None:
     config_header += config_entry(
         1, current_system_boot_spec, str(config("distroName")), time, generation
     )
+    if config("extraEntriesPosition") == "beforeGenerations":
+        config_header += str(config("extraEntries"))
     config_file = config_header + config_file
 
     config_file_path = os.path.join(limine_install_dir, "limine.conf")
     config_file += f"\n# {config('distroName')} boot entries end here\n\n"
 
-    config_file += str(config("extraEntries"))
+    if config("extraEntriesPosition") == "end":
+        config_file += str(config("extraEntries"))
 
     with open(f"{config_file_path}.tmp", "w") as file:
         file.truncate()
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index e658d24569e5..6e7688ed29cc 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -77,7 +77,13 @@ let
       resolution = cfg.resolution;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
       hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
-      extraEntries = cfg.extraEntries;
+      # `types.lines` does not guarantee a trailing newline, but the entries may be
+      # followed by the generation folders.
+      extraEntries = lib.optionalString (
+        cfg.extraEntries != ""
+      ) "${lib.removeSuffix "\n" cfg.extraEntries}\n";
+      extraEntriesPosition = cfg.extraEntriesPosition;
+      expandGenerations = cfg.expandGenerations;
       additionalFiles = cfg.additionalFiles;
       validateChecksums = cfg.validateChecksums;
     }
@@ -150,7 +156,37 @@ in
           path: boot():///efi/memtest86/memtest86.efi
       '';
       description = ''
-        A string which is appended to the end of limine.conf. The config format can be found [here](https://github.com/limine-bootloader/limine/blob/trunk/CONFIG.md).
+        A string which is appended to the end of `limine.conf` by default. The config format can be found [here](https://github.com/limine-bootloader/limine/blob/trunk/CONFIG.md).
+
+        See {option}`boot.loader.limine.extraEntriesPosition` to place these entries
+        before the generation folders instead.
+      '';
+    };
+
+    extraEntriesPosition = lib.mkOption {
+      default = "end";
+      type = lib.types.enum [
+        "end"
+        "beforeGenerations"
+      ];
+      example = "beforeGenerations";
+      description = ''
+        Where {option}`boot.loader.limine.extraEntries` are placed in the boot menu.
+
+        - `"end"`: after the generation folders, at the end of `limine.conf`.
+        - `"beforeGenerations"`: directly after the default entry, so the
+          generation folders are listed last.
+      '';
+    };
+
+    expandGenerations = lib.mkOption {
+      default = true;
+      type = lib.types.bool;
+      example = false;
+      description = ''
+        Whether the folders listing the generations of each system profile
+        are expanded when the boot menu opens. If disabled, they start
+        collapsed and can still be expanded from the menu.
       '';
     };
 
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 085c41597f67..858d84678a95 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -14,6 +14,7 @@ let
     stableEntry = ./stable-entry.nix;
     uefi = ./uefi.nix;
     distroName = ./distroName.nix;
+    menuLayout = ./menu-layout.nix;
   };
 in
 lib.mapAttrs (_: runTest) tests
diff --git a/nixos/tests/limine/menu-layout.nix b/nixos/tests/limine/menu-layout.nix
new file mode 100644
index 000000000000..8f29aae6d9c1
--- /dev/null
+++ b/nixos/tests/limine/menu-layout.nix
@@ -0,0 +1,38 @@
+{ pkgs, ... }:
+{
+  name = "menuLayout";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.limine.expandGenerations = false;
+      boot.loader.limine.extraEntriesPosition = "beforeGenerations";
+      # No trailing newline: the module has to add one before the generation folders.
+      boot.loader.limine.extraEntries = "/Extra entry\n    protocol: efi\n    path: boot():/EFI/extra.efi";
+      boot.loader.timeout = 0;
+    };
+
+  testScript = /* python */ ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+
+    with subtest('Generation folder starts collapsed'):
+      machine.succeed("grep -x '/NixOS generations' /boot/limine/limine.conf")
+      machine.fail("grep -F '/+NixOS generations' /boot/limine/limine.conf")
+
+    with subtest('Extra entries come before the generation folder'):
+      extra = int(machine.succeed("grep -nx '/Extra entry' /boot/limine/limine.conf | cut -d: -f1"))
+      gens = int(machine.succeed("grep -nx '/NixOS generations' /boot/limine/limine.conf | cut -d: -f1"))
+      assert extra < gens, f"extra entry on line {extra}, generations on line {gens}"
+  '';
+}
diff --git a/pkgs/by-name/li/limine-install-ng/src/config.rs b/pkgs/by-name/li/limine-install-ng/src/config.rs
index 1a9ebbc9ac3c..91900718497c 100644
--- a/pkgs/by-name/li/limine-install-ng/src/config.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/config.rs
@@ -37,11 +37,24 @@ pub struct InstallConfig {
     /// `0` keeps every generation.
     pub max_generations: usize,
     pub extra_entries: String,
+    pub extra_entries_position: ExtraEntriesPosition,
+    /// Whether the generation folders start expanded in the menu.
+    pub expand_generations: bool,
     /// Destination relative to the ESP, mapped to its source.
     pub additional_files: BTreeMap<String, PathBuf>,
     pub validate_checksums: bool,
 }
 
+/// Where the extra entries are placed in `limine.conf`.
+#[derive(Debug, Deserialize)]
+#[serde(rename_all = "camelCase")]
+pub enum ExtraEntriesPosition {
+    /// After the generation folders, at the end of the file.
+    End,
+    /// Directly after the default entry, before the generation folders.
+    BeforeGenerations,
+}
+
 #[derive(Debug, Deserialize)]
 #[serde(rename_all = "camelCase")]
 pub struct FileSystem {
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
index 6a840a8f4c74..fcbb3a413241 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
@@ -12,7 +12,7 @@ use anyhow::{Context, Result};
 
 use super::files::{BootFiles, file_name};
 use crate::bootspec::{BootJson, Xen, join_params};
-use crate::config::InstallConfig;
+use crate::config::{ExtraEntriesPosition, InstallConfig};
 use crate::profiles::{self, Profile};
 
 pub(super) fn render(
@@ -49,12 +49,13 @@ impl Renderer<'_> {
         }
         writeln!(header, "\n# {distro} boot entries start here")?;
 
+        let expand = if config.expand_generations { "+" } else { "" };
         let mut generations = String::new();
         let mut current_matches = Vec::new();
         for profile in Profile::all(profiles_dir)? {
             match profile.name() {
-                None => writeln!(generations, "/+{distro} generations")?,
-                Some(name) => writeln!(generations, "/+{distro} profile '{name}'")?,
+                None => writeln!(generations, "/{expand}{distro} generations")?,
+                Some(name) => writeln!(generations, "/{expand}{distro} profile '{name}'")?,
             }
             let mut numbers = profile.generations(config.max_generations)?;
             numbers.reverse();
@@ -76,10 +77,12 @@ impl Renderer<'_> {
         };
         header += &self.entry(1, &current, distro, time, generation)?;
 
-        let conf = format!(
-            "{header}{generations}\n# {distro} boot entries end here\n\n{}",
-            config.extra_entries
-        );
+        let (before, after) = match config.extra_entries_position {
+            ExtraEntriesPosition::End => ("", config.extra_entries.as_str()),
+            ExtraEntriesPosition::BeforeGenerations => (config.extra_entries.as_str(), ""),
+        };
+        let conf =
+            format!("{header}{before}{generations}\n# {distro} boot entries end here\n\n{after}");
         Ok(conf.trim().to_owned())
     }
 
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index 080691590636..07b24316a946 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -137,6 +137,19 @@ fn installs_and_reinstalls() {
     assert!(!conf.contains(&t1), "{conf}");
     assert!(conf.contains("\n//+Generation 1\n"), "{conf}");
 
+    // The generation folders can start collapsed and be listed after the extra entries.
+    let conf = install(&config(json!({
+        "expandGenerations": false,
+        "extraEntriesPosition": "beforeGenerations",
+    })));
+    assert!(
+        conf.contains("\n/memtest\n  protocol: efi\n/NixOS generations\n"),
+        "{conf}"
+    );
+    assert!(conf.contains("\n/NixOS profile 'extra'\n"), "{conf}");
+    assert!(!conf.contains("/+NixOS"), "{conf}");
+    assert!(conf.ends_with("# NixOS boot entries end here"), "{conf}");
+
     fs::remove_dir_all(&base).unwrap();
 }
 
@@ -360,6 +373,8 @@ term_margin: 4
         "resolution": null,
         "maxGenerations": 0,
         "extraEntries": "/memtest\n  protocol: efi\n",
+        "extraEntriesPosition": "end",
+        "expandGenerations": true,
         "additionalFiles": { "efi/memtest/memtest.efi": path("store/mem-memtest/memtest.efi") },
         "validateChecksums": false,
     })
