From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos/userborn: fix the legacy import breaking existing systems
Date: Thu, 05 Nov 2026 21:30:42 +0000
Message-ID: <583792.patch.9c6c6fe0b22e@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/9c6c6fe0b22e074c980dc600dca427b7fd52a517
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip the import if the old state directory exists, and never import ranges
that are already in use.
---
 .../manual/release-notes/rl-2705.section.md   |   2 +-
 nixos/modules/services/system/userborn.nix    |   2 +
 nixos/tests/userborn-migration.nix            |  21 +++
 .../us/userborn-import-legacy/src/main.rs     | 149 ++++++++++++++----
 4 files changed, 146 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 23aea99b92e7..07db879c92e4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -60,7 +60,7 @@
 
 - `tayga` was updated to 0.9.7, which only attaches to multi-queue tun devices. `services.tayga` now creates its device that way, but systemd-networkd does not recreate an existing device. If you use [](#opt-networking.useNetworkd), `tayga.service` fails after switching until you reboot or run `ip link delete nat64 && systemctl restart systemd-networkd tayga`.
 
-- [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. `/var/lib/userborn` can be deleted afterwards. On systems that migrated from `update-users-groups.pl`, the legacy state import runs once more unless `/var/lib/nixos/uid-map` is removed first.
+- [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. On systems that migrated from `update-users-groups.pl`, keep `/var/lib/userborn` or remove `/var/lib/nixos/uid-map` as well, otherwise the legacy state import can run once more.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index c88266cb721b..8b787efe0815 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -208,6 +208,8 @@ in
           ConditionPathExists = [
             "/var/lib/nixos/uid-map"
             "!${previousConfigPath}"
+            # State directory of older versions of this module.
+            "!/var/lib/userborn"
           ];
         };
         serviceConfig = {
diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix
index b8c49c128697..01effde4f4bd 100644
--- a/nixos/tests/userborn-migration.nix
+++ b/nixos/tests/userborn-migration.nix
@@ -163,6 +163,27 @@
           ).strip()
           t.assertEqual(result, "ConditionResult=no")
 
+      with subtest("import is skipped if an older userborn module already ran"):
+          machine.succeed("mkdir /var/lib/userborn", "rm /etc/previous-userborn.json")
+          machine.succeed("systemctl restart userborn-import-legacy.service")
+          result = machine.succeed(
+              "systemctl show -p ConditionResult userborn-import-legacy.service"
+          ).strip()
+          t.assertEqual(result, "ConditionResult=no")
+          machine.succeed("rmdir /var/lib/userborn")
+
+      with subtest("import does not seed subid ranges that are in use"):
+          start = survivor_subuid.split(":")[1]
+          machine.succeed(
+              f"sed -i 's/^{{/{{\"removed\":{start},/' /var/lib/nixos/auto-subuid-map"
+          )
+          machine.succeed("rm /etc/previous-userborn.json")
+          machine.succeed("systemctl restart userborn-import-legacy.service userborn.service")
+          machine.fail("grep '^removed:' /etc/subuid /etc/subgid")
+          t.assertEqual(
+              machine.succeed("grep '^survivor:' /etc/subuid").strip(), survivor_subuid
+          )
+
       with subtest("legacy import service can be excluded"):
           switch("userborn-without-import")
           machine.fail("systemctl cat userborn-import-legacy.service")
diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
index 7dbf3f427264..8c53ae3d3656 100644
--- a/pkgs/by-name/us/userborn-import-legacy/src/main.rs
+++ b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
@@ -21,6 +21,7 @@ use anyhow::{Context, Result, bail};
 
 const LEGACY: &str = "/var/lib/nixos";
 const PREVIOUS_NAME: &str = "previous-userborn.json";
+const AUTO_SUBID_COUNT: u64 = 65536;
 
 fn main() -> ExitCode {
     match run() {
@@ -287,35 +288,89 @@ fn import_subids(args: &Args) -> Result<()> {
         return Ok(());
     }
 
-    for fname in ["subuid", "subgid"] {
-        seed_subid_file(&args.directory.join(fname), &auto_map)?;
-    }
-
-    Ok(())
+    let paths = ["subuid", "subgid"].map(|fname| args.directory.join(fname));
+    seed_subid_files(&paths, &auto_map)
 }
 
 /// Append an auto-style range for every name in `auto_map` that has no
-/// entry in `path` yet.
-fn seed_subid_file(path: &Path, auto_map: &BTreeMap<String, u32>) -> Result<()> {
-    touch(path, 0o644)?;
-
-    let text = fs::read_to_string(path).with_context(|| format!("reading {}", path.display()))?;
-    let seen: HashSet<&str> = text
-        .lines()
-        .filter_map(|line| line.split(':').next())
-        .filter(|name| !name.is_empty())
-        .collect();
+/// entry yet, unless another owner uses the range in either file. userborn
+/// copies auto ranges between the files and fails if ranges of different
+/// owners overlap.
+fn seed_subid_files(paths: &[PathBuf; 2], auto_map: &BTreeMap<String, u32>) -> Result<()> {
+    let mut entries = Vec::new();
+    for path in paths {
+        touch(path, 0o644)?;
+        entries.push(load_subid_db(path)?);
+    }
 
-    let mut new_lines = Vec::new();
+    let mut free = BTreeMap::new();
     for (name, &start) in auto_map {
-        if seen.contains(name.as_str()) {
+        if entries.iter().all(|db| db.iter().any(|e| e.name == *name)) {
+            continue;
+        }
+        let candidate = SubidEntry {
+            name: name.clone(),
+            start: start.into(),
+            count: AUTO_SUBID_COUNT,
+        };
+        let conflict = entries
+            .iter()
+            .flatten()
+            .chain(free.values())
+            .find(|other| candidate.conflicts_with(other));
+        if let Some(other) = conflict {
+            warn(&format!(
+                "subordinate id range {start} from auto-subuid-map for {name:?} is already used by {:?}; skipping",
+                other.name
+            ));
             continue;
         }
-        let line = format!("{name}:{start}:65536");
-        info(&format!("seeding {}: {line}", path.display()));
-        new_lines.push(line);
+        free.insert(name, candidate);
+    }
+
+    for (path, existing) in paths.iter().zip(&entries) {
+        let seen: HashSet<&str> = existing.iter().map(|entry| entry.name.as_str()).collect();
+        let mut new_lines = Vec::new();
+        for entry in free.values() {
+            if seen.contains(entry.name.as_str()) {
+                continue;
+            }
+            let line = format!("{}:{}:{}", entry.name, entry.start, entry.count);
+            info(&format!("seeding {}: {line}", path.display()));
+            new_lines.push(line);
+        }
+        append_lines(path, &new_lines)?;
+    }
+    Ok(())
+}
+
+struct SubidEntry {
+    name: String,
+    start: u64,
+    count: u64,
+}
+
+impl SubidEntry {
+    fn conflicts_with(&self, other: &Self) -> bool {
+        self.name != other.name
+            && self.start < other.start.saturating_add(other.count)
+            && other.start < self.start.saturating_add(self.count)
     }
-    append_lines(path, &new_lines)
+}
+
+fn load_subid_db(path: &Path) -> Result<Vec<SubidEntry>> {
+    let text = fs::read_to_string(path).with_context(|| format!("reading {}", path.display()))?;
+    Ok(text
+        .lines()
+        .filter_map(|line| {
+            let mut fields = line.trim().split(':');
+            Some(SubidEntry {
+                name: fields.next()?.to_owned(),
+                start: fields.next()?.parse().ok()?,
+                count: fields.next()?.parse().ok()?,
+            })
+        })
+        .collect())
 }
 
 /// Populate `previous-userborn.json` from `declarative-{users,groups}`.
@@ -415,17 +470,57 @@ mod tests {
 
     #[test]
     fn seed_subid_skips_existing_names() {
-        let dir = tempdir();
-        let p = dir.join("subuid");
-        fs::write(&p, "carol:100000:65536\n").unwrap();
         let map = BTreeMap::from([("carol".into(), 424242), ("dave".into(), 165536)]);
-        seed_subid_file(&p, &map).unwrap();
+        let expected = "carol:100000:65536\ndave:165536:65536\n";
         assert_eq!(
-            fs::read_to_string(&p).unwrap(),
-            "carol:100000:65536\ndave:165536:65536\n"
+            seeded("carol:100000:65536\n", "carol:100000:65536\n", &map),
+            [expected, expected]
+        );
+    }
+
+    #[test]
+    fn seed_subid_skips_overlapping_ranges() {
+        let map = BTreeMap::from([
+            ("same".into(), 100000),
+            ("partial".into(), 165535),
+            ("adjacent".into(), 165536),
+        ]);
+        let expected = "carol:100000:65536\nadjacent:165536:65536\n";
+        assert_eq!(
+            seeded("carol:100000:65536\n", "carol:100000:65536\n", &map),
+            [expected, expected]
         );
     }
 
+    #[test]
+    fn seed_subid_checks_both_files_for_overlaps() {
+        let map = BTreeMap::from([("dave".into(), 100000)]);
+        assert_eq!(
+            seeded("carol:100000:65536\n", "", &map),
+            ["carol:100000:65536\n", ""]
+        );
+        assert_eq!(
+            seeded("", "carol:100000:65536\n", &map),
+            ["", "carol:100000:65536\n"]
+        );
+    }
+
+    #[test]
+    fn seed_subid_restores_own_range_missing_from_one_file() {
+        let map = BTreeMap::from([("carol".into(), 100000)]);
+        let expected = "carol:100000:65536\n";
+        assert_eq!(seeded(expected, "", &map), [expected, expected]);
+    }
+
+    fn seeded(subuid: &str, subgid: &str, map: &BTreeMap<String, u32>) -> [String; 2] {
+        let dir = tempdir();
+        let paths = [dir.join("subuid"), dir.join("subgid")];
+        fs::write(&paths[0], subuid).unwrap();
+        fs::write(&paths[1], subgid).unwrap();
+        seed_subid_files(&paths, map).unwrap();
+        paths.map(|p| fs::read_to_string(p).unwrap())
+    }
+
     #[test]
     fn id_map_missing_is_empty() {
         let dir = tempdir();
