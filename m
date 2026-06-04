From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos-init: make firmware and modprobe_binary optional
Date: Thu, 04 Jun 2026 11:17:15 +0000
Message-ID: <527922.patch.a69fff8e7233@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/a69fff8e7233ca89fa591355cbb697679719e5f2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to opt out of these steps when something else manages them or
they don't apply, for instance in a container without its own kernel.
---
 pkgs/by-name/ni/nixos-init/src/activate.rs | 16 ++++++++++++----
 pkgs/by-name/ni/nixos-init/src/config.rs   |  4 ++--
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index ff0c8b3825fc..2469587358fe 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -37,11 +37,19 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
     let system_path = PathBuf::from(prefix).join("run/current-system");
     atomic_symlink(&toplevel, system_path)?;
 
-    log::info!("Setting up modprobe...");
-    setup_modprobe(&config.modprobe_binary)?;
+    if let Some(modprobe_binary) = &config.modprobe_binary {
+        log::info!("Setting up modprobe...");
+        setup_modprobe(modprobe_binary)?;
+    } else {
+        log::info!("No modprobe binary provided. Not setting up modprobe.");
+    }
 
-    log::info!("Setting up firmware search paths...");
-    setup_firmware_search_path(&config.firmware)?;
+    if let Some(firmware) = &config.firmware {
+        log::info!("Setting up firmware search paths...");
+        setup_firmware_search_path(firmware)?;
+    } else {
+        log::info!("No firmware path provided. Not setting up firmware search paths.");
+    }
 
     setup_usr_layout(
         prefix,
diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
index fa5eea0d3605..eb93ff34ed86 100644
--- a/pkgs/by-name/ni/nixos-init/src/config.rs
+++ b/pkgs/by-name/ni/nixos-init/src/config.rs
@@ -7,8 +7,8 @@ use bootspec::BootJson;
 
 #[derive(Deserialize)]
 pub struct Config {
-    pub firmware: String,
-    pub modprobe_binary: String,
+    pub firmware: Option<String>,
+    pub modprobe_binary: Option<String>,
     pub nix_store_mount_opts: Vec<String>,
     pub env_binary: Option<String>,
     pub sh_binary: Option<String>,
