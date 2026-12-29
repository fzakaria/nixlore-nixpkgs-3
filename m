From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] switch-to-configuration-ng: detect NixOS using only os-release
Date: Tue, 29 Dec 2026 11:17:54 +0000
Message-ID: <608883.patch.2adf714ac6d2@nixpkgs.nixlore.dev>
In-Reply-To: <608883@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883/commits/2adf714ac6d217bd80888a112fedb3459078d5d2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/NIXOS does not exist when using the etc overlay.
We use the standard /etc/os-release instead.
---
 nixos/modules/installer/cd-dvd/iso-image.nix  |  2 +-
 nixos/modules/installer/netboot/netboot.nix   |  2 +-
 nixos/modules/installer/sd-card/sd-image.nix  |  2 +-
 .../system/activation/switchable-system.nix   |  1 -
 nixos/tests/switch-test.nix                   |  4 +-
 .../sw/switch-to-configuration-ng/src/main.rs | 45 ++++++++++++++-----
 6 files changed, 38 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ff3277de9409..83c85e04ab8c 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -1026,7 +1026,7 @@ in
         # CD in the Nix database in the tmpfs.
         ${lib.getExe' config.nix.package.out "nix-store"} --load-db < /nix/store/nix-path-registration
 
-        # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
+        # nixos-rebuild requires a "system" profile and some tools check for /etc/NIXOS.
         touch /etc/NIXOS
         ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
       '';
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index e2e0fd78d177..bf93ae4820f3 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -190,7 +190,7 @@ with lib;
         # in the Nix database in the tmpfs.
         ${lib.getExe' config.nix.package "nix-store"} --load-db < /nix/store/nix-path-registration
 
-        # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
+        # nixos-rebuild requires a "system" profile and some tools check for /etc/NIXOS.
         touch /etc/NIXOS
         ${lib.getExe' config.nix.package "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
       '';
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 13cf0d9424c8..2fb2c8a5f863 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -438,7 +438,7 @@ in
         script = ''
           ${lib.getExe' config.nix.package.out "nix-store"} --load-db < ${nixPathRegistrationFile}
 
-          # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
+          # nixos-rebuild requires a "system" profile and some tools check for /etc/NIXOS.
           touch /etc/NIXOS
           ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
 
diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 7919cc5804aa..3f770aa96718 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -55,7 +55,6 @@
           wrapProgram $out/bin/switch-to-configuration \
             --set OUT $out \
             --set TOPLEVEL ''${!toplevelVar} \
-            --set DISTRO_ID ${lib.escapeShellArg config.system.nixos.distroId} \
             --set INSTALL_BOOTLOADER ${lib.escapeShellArg config.system.build.installBootLoader} \
             --set PRE_SWITCH_CHECK ${lib.escapeShellArg config.system.preSwitchChecksScript} \
             ${
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 344e08afc936..5581a1057a36 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -1003,9 +1003,7 @@ in
       machine.succeed(
           "${stderrRunner} ${originalSystem}/bin/switch-to-configuration test"
       )
-      # This tests whether the /etc/os-release parser works which is a fallback
-      # when /etc/NIXOS is missing. If the parser does not work, switch-to-configuration
-      # would fail.
+      # switch-to-configuration must only rely on /etc/os-release
       machine.succeed("rm /etc/NIXOS")
       machine.succeed(
           "${stderrRunner} ${otherSystem}/bin/switch-to-configuration test"
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 0792ab481996..5c7ac401c1b3 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -230,6 +230,15 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
     }))
 }
 
+/// Whether os-release describes NixOS or a derivative of it.
+fn is_nixos(os_release: &HashMap<String, String>) -> bool {
+    ["ID", "ID_LIKE"]
+        .iter()
+        .filter_map(|key| os_release.get(*key))
+        .flat_map(|value| value.trim_matches(['"', '\'']).split_whitespace())
+        .any(|id| id == "nixos")
+}
+
 fn do_pre_switch_check(command: &str, toplevel: &Path, action: &Action) -> Result<()> {
     let mut cmd_split = command.split_whitespace();
     let Some(argv0) = cmd_split.next() else {
@@ -1813,7 +1822,6 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
     let old_toplevel = Path::new("/run/current-system")
         .canonicalize()
         .unwrap_or_else(|_| PathBuf::from("/run/current-system"));
-    let distro_id = required_env("DISTRO_ID")?;
     let pre_switch_check = required_env("PRE_SWITCH_CHECK")?;
     let install_bootloader = required_env("INSTALL_BOOTLOADER")?;
     let new_systemd = PathBuf::from(required_env("SYSTEMD")?);
@@ -1832,16 +1840,7 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
 
     let os_release = parse_os_release().context("Failed to parse os-release")?;
 
-    let distro_id_re = Regex::new(format!("^\"?{distro_id}\"?$").as_str())
-        .context("Invalid regex for distro ID")?;
-
-    // This is a NixOS installation if it has /etc/NIXOS or a proper /etc/os-release.
-    if !Path::new("/etc/NIXOS").is_file()
-        && !os_release
-            .get("ID")
-            .map(|id| distro_id_re.is_match(id))
-            .unwrap_or_default()
-    {
+    if !is_nixos(&os_release) {
         eprintln!("This is not a NixOS installation!");
         die();
     }
@@ -2802,6 +2801,30 @@ mod tests {
         super::loaded_from(fragment.to_str().unwrap(), super::UnitScope::User, toplevel)
     }
 
+    #[test]
+    fn is_nixos() {
+        for (id, id_like, expected) in [
+            (Some("nixos"), None, true),
+            (Some("\"nixos\""), None, true),
+            (Some("\"my-distro\""), Some("nixos"), true),
+            (Some("foo"), Some("\"bar nixos\""), true),
+            (Some("debian"), None, false),
+            (Some("ubuntu"), Some("debian"), false),
+            (Some("foo"), Some("notnixos"), false),
+            (None, None, false),
+        ] {
+            let os_release = [("ID", id), ("ID_LIKE", id_like)]
+                .into_iter()
+                .filter_map(|(key, value)| Some((key.to_string(), value?.to_string())))
+                .collect();
+            assert_eq!(
+                super::is_nixos(&os_release),
+                expected,
+                "ID={id:?} ID_LIKE={id_like:?}"
+            );
+        }
+    }
+
     #[test]
     fn path_in_toplevel() {
         let toplevel = Path::new("/nix/store/abc-nixos-system");
