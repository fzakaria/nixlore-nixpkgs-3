From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] switch-to-configuration-ng: skip reloading mounts that have no unit
Date: Thu, 24 Dec 2026 09:06:20 +0000
Message-ID: <606823.patch.d7dd845cbad9@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/d7dd845cbad905eb84165643c92ec5dd5e78274a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090620.nEooJXoI9fcG9cR9L4OFUNfWKcVH8wYUWt8JTV9s8-o@z>

systemd does not create mount units for API file systems like /run or
/dev/shm, so changing the fstab options of such a mount made the switch
abort.
---
 nixos/tests/switch-test.nix                            | 6 ++++++
 pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs | 9 +++++++--
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 0b3888ef779c..7918a79e1eb1 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -130,6 +130,8 @@ in
               virtualisation.fileSystems."/".device = lib.mkForce "auto";
             };
 
+            runSizeModified.configuration.boot.runSize = "64m";
+
             automount.configuration = {
               virtualisation.fileSystems."/testauto" = {
                 device = "tmpfs";
@@ -1095,6 +1097,10 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_lacks(out, "the following new units were started:")
+          # API file systems have no mount unit to reload
+          switch_to_specialisation("${machine}", "")
+          out = switch_to_specialisation("${machine}", "runSizeModified")
+          assert_lacks(out, "reloading the following units:")
           # add an automount
           out = switch_to_specialisation("${machine}", "automount")
           assert_lacks(out, "stopping the following units:")
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..06437e780eaf 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1013,14 +1013,19 @@ impl MigrationAction {
 }
 
 fn unit_is_active(conn: &LocalConnection, unit: &str) -> Result<bool> {
-    let unit_object_path = conn
+    // fstab entries for API file systems like /run have no mount unit.
+    let unit_object_path = match conn
         .with_proxy(
             "org.freedesktop.systemd1",
             "/org/freedesktop/systemd1",
             Duration::from_millis(5000),
         )
         .get_unit(unit)
-        .with_context(|| format!("Failed to get unit {unit}"))?;
+    {
+        Ok(path) => path,
+        Err(err) if err.name() == Some("org.freedesktop.systemd1.NoSuchUnit") => return Ok(false),
+        Err(err) => return Err(err).with_context(|| format!("Failed to get unit {unit}")),
+    };
 
     let active_state: String = conn
         .with_proxy(
