From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos-init: only emit journal priority prefixes when stderr is the journal
Date: Thu, 04 Jun 2026 11:17:21 +0000
Message-ID: <527922.patch.1dd65b84369f@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/1dd65b84369f4035ca872bb5579394cc66109f84
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activation/nixos-init.nix  |  6 +++
 pkgs/by-name/ni/nixos-init/Cargo.lock  |  1 +
 pkgs/by-name/ni/nixos-init/Cargo.toml  |  1 +
 pkgs/by-name/ni/nixos-init/src/main.rs | 55 +++++++++++++++++++-------
 4 files changed, 48 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/activation/nixos-init.nix b/nixos/tests/activation/nixos-init.nix
index 30f125231ac8..951970aec597 100644
--- a/nixos/tests/activation/nixos-init.nix
+++ b/nixos/tests/activation/nixos-init.nix
@@ -34,6 +34,12 @@
 
       with subtest("activation"):
         t.assertEqual("${nodes.machine.system.build.toplevel}", machine.succeed("readlink /run/current-system").strip())
+
+        # Verify journal priority prefixes are emitted (and parsed) when stderr
+        # is the journal: the message should be at info level (6) and the
+        # message text should not contain a literal "<6>".
+        machine.succeed("journalctl -b -p info..info -o cat | grep -F 'Setting up /run/current-system'")
+        machine.fail("journalctl -b -o cat | grep -F '<6>Setting up'")
         t.assertEqual("${nodes.machine.hardware.firmware}/lib/firmware", machine.succeed("cat /sys/module/firmware_class/parameters/path").strip())
         t.assertEqual("${pkgs.kmod}/bin/modprobe", machine.succeed("cat /proc/sys/kernel/modprobe").strip())
         t.assertEqual("${nodes.machine.environment.usrbinenv}", machine.succeed("readlink /usr/bin/env").strip())
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.lock b/pkgs/by-name/ni/nixos-init/Cargo.lock
index c04064ab1d96..caad44faaa0b 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.lock
+++ b/pkgs/by-name/ni/nixos-init/Cargo.lock
@@ -127,6 +127,7 @@ dependencies = [
  "indoc",
  "log",
  "pathrs",
+ "rustix",
  "serde",
  "serde_json",
  "tempfile",
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 1476283b66e1..6bf08e16a327 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.toml
+++ b/pkgs/by-name/ni/nixos-init/Cargo.toml
@@ -8,6 +8,7 @@ anyhow = "1.0.98"
 log = "0.4.27"
 env_logger = { version = "0.11.8", default-features = false }
 pathrs = "0.2.2"
+rustix = { version = "1.1.3", features = ["fs"] }
 serde = { version = "1.0.228", features = ["derive"] }
 serde_json = "1.0.145"
 xattr = "1.6.1"
diff --git a/pkgs/by-name/ni/nixos-init/src/main.rs b/pkgs/by-name/ni/nixos-init/src/main.rs
index 574f7f45e4b9..789016908ef5 100644
--- a/pkgs/by-name/ni/nixos-init/src/main.rs
+++ b/pkgs/by-name/ni/nixos-init/src/main.rs
@@ -1,4 +1,4 @@
-use std::{env, io::Write, process::ExitCode};
+use std::{env, io::Write, os::fd::AsFd, process::ExitCode};
 
 use log::Level;
 
@@ -35,25 +35,50 @@ fn main() -> ExitCode {
     }
 }
 
-// Setup the logger to use the kernel's `printk()` scheme.
+// Setup the logger.
 //
-// This way, systemd can interpret the levels correctly.
+// When stderr is connected to the journal, use the kernel `printk()` scheme
+// so systemd can interpret the levels. Otherwise (interactive switch, plain
+// terminal) use a plain format without the `<N>` prefix.
 fn setup_logger() {
     let env = env_logger::Env::default().filter_or("LOG_LEVEL", "info");
+    let to_journal = stderr_is_journal();
 
     env_logger::Builder::from_env(env)
-        .format(|buf, record| {
-            writeln!(
-                buf,
-                "<{}>{}",
-                match record.level() {
-                    Level::Error => 3,
-                    Level::Warn => 4,
-                    Level::Info => 6,
-                    Level::Debug | Level::Trace => 7,
-                },
-                record.args()
-            )
+        .format(move |buf, record| {
+            if to_journal {
+                writeln!(
+                    buf,
+                    "<{}>{}",
+                    match record.level() {
+                        Level::Error => 3,
+                        Level::Warn => 4,
+                        Level::Info => 6,
+                        Level::Debug | Level::Trace => 7,
+                    },
+                    record.args()
+                )
+            } else {
+                writeln!(buf, "{}", record.args())
+            }
         })
         .init();
 }
+
+// Check whether stderr is connected to the systemd journal.
+//
+// Per systemd.exec(5), $JOURNAL_STREAM holds the dev:ino of the journal
+// stream and must be compared against stderr's actual dev:ino, since the
+// variable is inherited across exec.
+fn stderr_is_journal() -> bool {
+    let Ok(var) = env::var("JOURNAL_STREAM") else {
+        return false;
+    };
+    let Some((dev, ino)) = var.split_once(':') else {
+        return false;
+    };
+    let (Ok(dev), Ok(ino)) = (dev.parse::<u64>(), ino.parse::<u64>()) else {
+        return false;
+    };
+    rustix::fs::fstat(std::io::stderr().as_fd()).is_ok_and(|s| s.st_dev == dev && s.st_ino == ino)
+}
