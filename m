From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: handle units loaded from outside /etc
Date: Mon, 30 Nov 2026 12:22:37 +0000
Message-ID: <595537.patch.dda3fb66e267@nixpkgs.nixlore.dev>
In-Reply-To: <595537@nixpkgs.nixlore.dev>
References: <595537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595537/commits/dda3fb66e267502cec912ae2a715e59c31d1dad7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a subtle bug that I found while working on a VM test.
systemd adds the resolved path of every unit directory to its search
path. When a profile's share/systemd/user is a symlink into a single
store path, a unit symlink in /etc/systemd/user that resolves into that
store path is ignored as a self-alias, and systemd loads the unit from
the profile instead. Its FragmentPath is then outside /etc/systemd/user,
so stc skipped it and never restarted or stopped it.

This happens for any package that is the only one with user units in a
profile, which can happen for instance for VM tests.
---
 nixos/tests/switch-test.nix                   | 116 ++++++++++
 .../sw/switch-to-configuration-ng/src/main.rs | 202 ++++++++++++++++--
 2 files changed, 296 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 0b3888ef779c..344e08afc936 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -73,6 +73,19 @@ let
     exec ${lib.getExe' pkgs.coreutils "cat"} <&3 >/dev/null
   '';
 
+  symlinkedUserUnitPackage =
+    version:
+    pkgs.writeTextFile {
+      name = "symlinked-user-unit-${version}";
+      destination = "/lib/systemd/user/symlinked.service";
+      text = ''
+        [Service]
+        Type=oneshot
+        RemainAfterExit=true
+        ExecStart=${pkgs.runtimeShell} -c 'echo ${version} > %t/symlinked-version'
+      '';
+    };
+
 in
 {
   name = "switch-test-${part}";
@@ -818,6 +831,52 @@ in
               systemd.user.services.migrated.restartIfChanged = false;
             };
 
+            # The unit linked.service is reachable through two symlinks:
+            #   /etc/systemd/user/linked.service -> $pkg/lib/systemd/user/linked.service
+            #   /etc/profiles/per-user/usertest/share/systemd/user -> $pkg/share/systemd/user
+            # where $pkg/lib/systemd/user is itself a symlink to $pkg/share/systemd/user.
+            # The second symlink puts $pkg/share/systemd/user on systemd's search path.
+            # The first one then looks like an alias of linked.service to itself, so
+            # systemd ignores it and loads linked.service from the profile instead.
+            linkedUserUnit.configuration =
+              let
+                pkg = pkgs.stdenvNoCC.mkDerivation {
+                  name = "linked-user-unit";
+                  dontUnpack = true;
+                  installPhase = ''
+                    mkdir -p $out/lib/systemd/user
+                    cat > $out/lib/systemd/user/linked.service <<EOF
+                    [Service]
+                    Type=oneshot
+                    RemainAfterExit=true
+                    ExecStart=${pkgs.coreutils}/bin/true
+                    EOF
+                  '';
+                };
+              in
+              {
+                systemd.packages = [ pkg ];
+                # Must be the only package here, or buildEnv creates a real directory.
+                users.users.usertest.packages = [ pkg ];
+              };
+
+            linkedUserUnitModified.configuration = {
+              imports = [ linkedUserUnit.configuration ];
+              systemd.user.services.linked.serviceConfig.X-Test = "1";
+            };
+
+            symlinkedUserUnit.configuration.systemd.packages = [ (symlinkedUserUnitPackage "v1") ];
+
+            symlinkedUserUnitBumped.configuration = {
+              systemd.packages = [ (symlinkedUserUnitPackage "v2") ];
+              system.userActivationScripts.dropHomeUnit = ''
+                if [ -e "$HOME/drop-home-unit" ]; then
+                  rm -f "$HOME/drop-home-unit" "$HOME/.config/systemd/user/symlinked.service"
+                  ${pkgs.systemd}/bin/systemctl --user daemon-reload
+                fi
+              '';
+            };
+
           }
           // forPart "basics" {
             no_inhibitors.configuration.system.switch.inhibitors = lib.mkForce { };
@@ -2042,5 +2101,62 @@ in
           user_systemctl("daemon-reload")
           user_systemctl("stop migrated.service")
           switch_to_specialisation("${machine}", "")
+
+      with subtest("user unit loaded from outside /etc/systemd/user"):
+          switch_to_specialisation("${machine}", "linkedUserUnit")
+          user_systemctl("start linked.service")
+
+          assert_contains(
+              user_systemctl("show -p FragmentPath linked.service"),
+              "FragmentPath=/etc/profiles/per-user/usertest/share/systemd/user/linked.service",
+          )
+
+          out = switch_to_specialisation("${machine}", "linkedUserUnitModified")
+          assert_contains(out, "stopping the following user units: linked.service")
+          assert_contains(out, "starting the following user units: linked.service")
+
+          out = switch_to_specialisation("${machine}", "")
+          assert_contains(out, "stopping the following user units: linked.service")
+          machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active linked.service")
+
+      def assert_symlinked_unit(fragment_dir, version):
+          user_systemctl("is-active symlinked.service")
+          assert_contains(
+              user_systemctl("show -p FragmentPath symlinked.service"),
+              f"{fragment_dir}/symlinked.service",
+          )
+          running = machine.succeed("cat /run/user/1001/symlinked-version").strip()
+          assert running == version, f"expected {version}, got {running}"
+
+      def start_from_home_symlink():
+          machine.succeed(
+              "sudo -u usertest mkdir -p ~usertest/.config/systemd/user",
+              "sudo -u usertest ln -sfn ${symlinkedUserUnitPackage "v1"}/lib/systemd/user/symlinked.service ~usertest/.config/systemd/user/symlinked.service",
+          )
+          user_systemctl("daemon-reload")
+          user_systemctl("restart symlinked.service")
+          assert_symlinked_unit("/.config/systemd/user", "v1")
+
+      with subtest("user activation removes a home symlink to the same package file"):
+          switch_to_specialisation("${machine}", "symlinkedUserUnit")
+          start_from_home_symlink()
+          machine.succeed("sudo -u usertest touch ~usertest/drop-home-unit")
+          out = switch_to_specialisation("${machine}", "symlinkedUserUnitBumped")
+          assert_lacks(out, "stopping the following user units: symlinked.service")
+          assert_contains(out, "restarting (post-activation) the following user units: symlinked.service")
+          assert_symlinked_unit("/etc/systemd/user", "v2")
+
+      with subtest("user unit shadowed by a home symlink to the same package file is left alone"):
+          switch_to_specialisation("${machine}", "symlinkedUserUnit")
+          start_from_home_symlink()
+          for specialisation in ["", "symlinkedUserUnit", "symlinkedUserUnitBumped"]:
+              out = switch_to_specialisation("${machine}", specialisation)
+              assert_lacks(out, "symlinked.service")
+              assert_symlinked_unit("/.config/systemd/user", "v1")
+
+          machine.succeed("sudo -u usertest rm -rf ~usertest/.config/systemd")
+          user_systemctl("daemon-reload")
+          user_systemctl("stop symlinked.service")
+          switch_to_specialisation("${machine}", "")
     '';
 }
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..0792ab481996 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1129,23 +1129,72 @@ fn unit_file_state(unit_file: impl AsRef<Path>) -> Result<UnitFileState> {
     }
 }
 
+/// Where `path` on the running system would point if `toplevel` were active.
+fn path_in_toplevel(toplevel: &Path, path: &Path) -> PathBuf {
+    if let Ok(rest) = path.strip_prefix("/run/current-system") {
+        toplevel.join(rest)
+    } else if let Ok(rest) = path.strip_prefix("/etc") {
+        toplevel.join("etc").join(rest)
+    } else {
+        path.to_path_buf()
+    }
+}
+
+/// Whether the unit that systemd loaded from `fragment_path` is the one that
+/// `toplevel` defines in the scope's unit directory.
+///
+/// Usually `fragment_path` is simply in that directory. The exception is when
+/// systemd's search path also contains the directory that the /etc symlink
+/// points into, for example:
+///   /etc/systemd/user/foo.service -> $pkg/share/systemd/user/foo.service
+///   /etc/profiles/per-user/alice/share/systemd/user -> $pkg/share/systemd/user
+/// systemd then ignores the first symlink as an alias of foo.service to itself,
+/// and loads foo.service from the profile.
+///
+/// A symlink to the same file in ~/.config/systemd/user does not count, because
+/// it shadows the unit in /etc.
+fn loaded_from(fragment_path: &str, scope: UnitScope, toplevel: &Path) -> bool {
+    let fragment_path = Path::new(fragment_path);
+    if fragment_path.starts_with(scope.current_dir()) {
+        return true;
+    }
+    let Some(name) = fragment_path.file_name() else {
+        return false;
+    };
+    let unit_dir = toplevel.join(scope.etc_dir());
+    // systemd only looks at the immediate symlink target
+    let Ok(target) = unit_dir.join(name).read_link() else {
+        return false;
+    };
+    let target = unit_dir.join(target);
+    if target.file_name() != Some(name) {
+        return false;
+    }
+    let fragment = path_in_toplevel(toplevel, fragment_path);
+    match (
+        target.parent().map(Path::canonicalize),
+        fragment.parent().map(Path::canonicalize),
+    ) {
+        (Some(Ok(target_dir)), Some(Ok(fragment_dir))) => target_dir == fragment_dir,
+        _ => false,
+    }
+}
+
 /// Iterate over currently active units in the given scope, compare the unit
-/// file in `old_unit_dir` against the one in `new_unit_dir`, and populate the
+/// file in `old_toplevel` against the one in `new_unit_dir`, and populate the
 /// action maps accordingly.
 ///
-/// Units whose FragmentPath does not live under the scope's NixOS-managed
-/// directory (`scope.current_dir()`) are skipped; this avoids touching
-/// generated units and, for the user scope, units that are shadowed by files
-/// in the user's home directory (e.g. those managed by home-manager).
+/// Units that are not `loaded_from` `old_toplevel` are skipped, e.g. generated
+/// units and user units shadowed by home-manager.
 ///
-/// `old_unit_dir` and `new_unit_dir` are taken explicitly rather than derived
+/// `old_toplevel` and `new_unit_dir` are taken explicitly rather than derived
 /// from the scope because by the time the user-scope child runs, /etc has
 /// already been switched to the new configuration, so the caller must supply
-/// a captured reference to the pre-switch unit directory.
+/// a captured reference to the pre-switch toplevel.
 fn collect_unit_changes(
     toplevel: &Path,
     scope: UnitScope,
-    old_unit_dir: &Path,
+    old_toplevel: &Path,
     new_unit_dir: &Path,
     current_active_units: &HashMap<String, UnitState>,
     units_to_stop: &mut HashMap<String, ()>,
@@ -1155,10 +1204,7 @@ fn collect_unit_changes(
     units_to_skip: &mut HashMap<String, ()>,
     units_to_filter: &mut HashMap<String, ()>,
 ) -> Result<()> {
-    let fragment_prefix = scope
-        .current_dir()
-        .to_str()
-        .expect("scope dir is valid UTF-8");
+    let old_unit_dir = &old_toplevel.join(scope.etc_dir());
     let start_list = scope.start_list_file();
     let reload_list = scope.reload_list_file();
 
@@ -1169,7 +1215,7 @@ fn collect_unit_changes(
         if !unit_state
             .proxy
             .get("org.freedesktop.systemd1.Unit", "FragmentPath")
-            .map(|fragment_path: String| fragment_path.starts_with(fragment_prefix))
+            .map(|fragment_path: String| loaded_from(&fragment_path, scope, old_toplevel))
             .unwrap_or_default()
         {
             continue;
@@ -1405,7 +1451,6 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
 
     let old_unit_dir = old_toplevel.join(scope.etc_dir());
     let new_unit_dir = toplevel.join(scope.etc_dir());
-    let fragment_dir = scope.current_dir();
 
     // Determine $XDG_CONFIG_HOME/systemd/user from the user manager's own
     // environment (we are spawned with env_clear()).
@@ -1449,6 +1494,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
     //   * anywhere else outside /etc ($XDG_DATA_HOME, $XDG_DATA_DIRS, ...):
     //     /etc outranks these, so only act when /etc is gaining the unit;
     //     if the previous generation already had it, leave it alone.
+    //     Self-aliased units (see `loaded_from`) count as /etc.
     // Pass 2's `now_etc` check verifies /etc actually won before acting.
     let migration_candidates: Vec<String> = current_active_units
         .iter()
@@ -1460,12 +1506,11 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             else {
                 return false;
             };
-            let fragment_parent = Path::new(&fragment_path).parent();
-
-            // Already in /etc: handled by pass 1.
-            if fragment_parent == Some(fragment_dir) {
+            // Handled by pass 1.
+            if loaded_from(&fragment_path, scope, &old_toplevel) {
                 return false;
             }
+            let fragment_parent = Path::new(&fragment_path).parent();
 
             // Loaded from ~/.config/systemd/user, which shadows /etc.
             if let Some(dir) = &user_config_unit_dir {
@@ -1483,7 +1528,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
     collect_unit_changes(
         &toplevel,
         scope,
-        &old_unit_dir,
+        &old_toplevel,
         &new_unit_dir,
         &current_active_units,
         &mut units_to_stop,
@@ -1642,7 +1687,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
                     let now_etc = unit_state
                         .proxy
                         .get("org.freedesktop.systemd1.Unit", "FragmentPath")
-                        .map(|p: String| Path::new(&p).parent() == Some(fragment_dir))
+                        .map(|p: String| loaded_from(&p, scope, &toplevel))
                         .unwrap_or(false);
                     if !now_etc {
                         // Still shadowed (or read error); leave it alone.
@@ -1939,7 +1984,7 @@ won't take effect until you reboot the system.
     collect_unit_changes(
         &toplevel,
         UnitScope::System,
-        UnitScope::System.current_dir(),
+        &old_toplevel,
         &toplevel.join(UnitScope::System.etc_dir()),
         &current_active_units,
         &mut units_to_stop,
@@ -2725,7 +2770,120 @@ fn main() -> anyhow::Result<()> {
 
 #[cfg(test)]
 mod tests {
-    use std::collections::HashMap;
+    use std::{
+        collections::HashMap,
+        os::unix::fs::symlink,
+        path::{Path, PathBuf},
+    };
+
+    struct TempDir(PathBuf);
+
+    impl TempDir {
+        fn new(test_name: &str) -> Self {
+            let path = std::env::temp_dir().join(format!("stc-{test_name}-{}", std::process::id()));
+            std::fs::create_dir_all(&path).unwrap();
+            Self(path.canonicalize().unwrap())
+        }
+
+        fn dir(&self, path: &str) -> PathBuf {
+            let dir = self.0.join(path);
+            std::fs::create_dir_all(&dir).unwrap();
+            dir
+        }
+    }
+
+    impl Drop for TempDir {
+        fn drop(&mut self) {
+            _ = std::fs::remove_dir_all(&self.0);
+        }
+    }
+
+    fn loaded_from_user_dir(fragment: &Path, toplevel: &Path) -> bool {
+        super::loaded_from(fragment.to_str().unwrap(), super::UnitScope::User, toplevel)
+    }
+
+    #[test]
+    fn path_in_toplevel() {
+        let toplevel = Path::new("/nix/store/abc-nixos-system");
+        for (path, expected) in [
+            (
+                "/run/current-system/sw/share/systemd/user/foo.service",
+                "/nix/store/abc-nixos-system/sw/share/systemd/user/foo.service",
+            ),
+            (
+                "/etc/profiles/per-user/alice/share/systemd/user/foo.service",
+                "/nix/store/abc-nixos-system/etc/profiles/per-user/alice/share/systemd/user/foo.service",
+            ),
+            (
+                "/home/alice/.config/systemd/user/foo.service",
+                "/home/alice/.config/systemd/user/foo.service",
+            ),
+            ("/etcetera/foo.service", "/etcetera/foo.service"),
+        ] {
+            assert_eq!(
+                super::path_in_toplevel(toplevel, Path::new(path)),
+                Path::new(expected)
+            );
+        }
+    }
+
+    #[test]
+    fn loaded_from_live_unit_dir() {
+        assert!(loaded_from_user_dir(
+            Path::new("/etc/systemd/user/foo.service"),
+            Path::new("/nonexistent")
+        ));
+    }
+
+    #[test]
+    fn loaded_from_self_alias_in_profile() {
+        let tmp = TempDir::new("self-alias");
+        let toplevel = tmp.dir("toplevel");
+        let unit_dir = tmp.dir("toplevel/etc/systemd/user");
+        let package_units = tmp.dir("package/share/systemd/user");
+        std::fs::write(package_units.join("foo.service"), "").unwrap();
+        symlink(
+            "../../share/systemd/user",
+            tmp.dir("package/lib/systemd").join("user"),
+        )
+        .unwrap();
+        symlink(
+            tmp.0.join("package/lib/systemd/user/foo.service"),
+            unit_dir.join("foo.service"),
+        )
+        .unwrap();
+        symlink(
+            &package_units,
+            tmp.dir("toplevel/etc/profiles/per-user/alice/share/systemd")
+                .join("user"),
+        )
+        .unwrap();
+        let profile_dir = Path::new("/etc/profiles/per-user/alice/share/systemd/user");
+
+        assert!(loaded_from_user_dir(
+            &profile_dir.join("foo.service"),
+            &toplevel
+        ));
+
+        assert!(!loaded_from_user_dir(
+            &profile_dir.join("missing.service"),
+            &toplevel
+        ));
+    }
+
+    #[test]
+    fn loaded_from_home_symlink_to_same_file() {
+        let tmp = TempDir::new("home-symlink");
+        let toplevel = tmp.dir("toplevel");
+        let unit_dir = tmp.dir("toplevel/etc/systemd/user");
+        let home_unit = tmp.dir("home/.config/systemd/user").join("foo.service");
+        let package_unit = tmp.dir("package/lib/systemd/user").join("foo.service");
+        std::fs::write(&package_unit, "").unwrap();
+        symlink(&package_unit, unit_dir.join("foo.service")).unwrap();
+        symlink(&package_unit, &home_unit).unwrap();
+
+        assert!(!loaded_from_user_dir(&home_unit, &toplevel));
+    }
 
     #[test]
     fn parse_fstab() {
