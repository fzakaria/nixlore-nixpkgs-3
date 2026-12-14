From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/openssh: serve an ECDSA NIST P-521 host key by default
Date: Mon, 14 Dec 2026 12:41:24 +0000
Message-ID: <602306.patch.462313b74c80@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/462313b74c80e9cf5b83855e7996de374c90f09f
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the Ed25519 host key from the defaults. Ed25519 is not a NIST
approved curve, and the fallback order for post-quantum capable
deployments is the CNSA suite: ECDSA P-521, ECDSA P-384, RSA 4096 and
RSA 3072.

Generate an ECDSA NIST P-521 key at
/etc/ssh/ssh_host_ecdsa_nistp521_key instead, which also supersedes the
ECDSA NIST P-384 key added earlier in this release cycle. Keep the RSA
4096 and ML-DSA-44 keys. Host keys are not protected by hybrid key
exchange, so the strongest classical curve is the one to ship.

Existing hosts warn about the changed host key, and pinned keys in
known_hosts or nix.buildMachines need updating.

This keeps nixosTests.ssh-audit red, as it already is on master:
ssh-audit 3.9.0 flags every NIST curve as backdoored and does not know
the ML-DSA keys yet. Upstream dropped the first claim in 471930e, after
the seed values of the curves were reverse engineered, and 3.9.1 brings
both fixes, so the test goes green with the package bump.

Assisted-by: Goose (Claude Sonnet 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 15 ++++++++++++++-
 nixos/modules/services/networking/ssh/sshd.nix    | 13 +++++--------
 nixos/tests/openssh.nix                           |  8 +++-----
 nixos/tests/selinux/default.nix                   |  6 +++---
 4 files changed, 25 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index af0a2b1601aa..5e1c578841ad 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -102,6 +102,19 @@
   { services.openssh.settings.KexAlgorithms = null; }
   ```
 
+- The default [](#opt-services.openssh.hostKeys) replaces the Ed25519 key and the ECDSA NIST P-384 one with an ECDSA NIST P-521 key. Ed25519 is not a NIST approved curve, and P-521 is the strongest curve of the CNSA suite. Clients warn about a changed host key on existing hosts. To keep serving the Ed25519 key, add it to the list:
+
+  ```nix
+  {
+    services.openssh.hostKeys = [
+      {
+        type = "ed25519";
+        path = "/etc/ssh/ssh_host_ed25519_key";
+      }
+    ];
+  }
+  ```
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
@@ -117,7 +130,7 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
-- `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
+- `services.openssh` now generates an ECDSA NIST P-521 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp521_key` by default.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index adfe56adde7e..5c9faa53c482 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -376,18 +376,14 @@ in
             bits = 4096;
             path = "/etc/ssh/ssh_host_rsa_key";
           }
-          {
-            type = "ed25519";
-            path = "/etc/ssh/ssh_host_ed25519_key";
-          }
           {
             type = "mldsa44-ed25519";
             path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
           }
           {
             type = "ecdsa";
-            bits = 384;
-            path = "/etc/ssh/ssh_host_ecdsa_nistp384_key";
+            bits = 521;
+            path = "/etc/ssh/ssh_host_ecdsa_nistp521_key";
           }
         ];
         example = [
@@ -398,8 +394,9 @@ in
             openSSHFormat = true;
           }
           {
-            type = "ed25519";
-            path = "/etc/ssh/ssh_host_ed25519_key";
+            type = "ecdsa";
+            bits = 521;
+            path = "/etc/ssh/ssh_host_ecdsa_key";
             comment = "key comment";
           }
         ];
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 66791a8d63eb..82aef4244132 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -499,16 +499,14 @@ in
             "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@server-no-sshd-with-key true",
             timeout=30
         )
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key")
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key.pub")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key.pub")
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp384_key")
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp384_key.pub")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp521_key")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp521_key.pub")
         server_no_sshd_with_key.fail("pgrep sshd")
 
         # Verify sshd serves the generated host keys.
-        for alg in ("ssh-mldsa44-ed25519", "ecdsa-sha2-nistp384"):
+        for alg in ("ssh-mldsa44-ed25519", "ecdsa-sha2-nistp521"):
             client.succeed(
                 f"ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -o HostKeyAlgorithms={alg} -i privkey.snakeoil root@server true",
                 timeout=30,
diff --git a/nixos/tests/selinux/default.nix b/nixos/tests/selinux/default.nix
index 547415d8003a..a417df58b9d7 100644
--- a/nixos/tests/selinux/default.nix
+++ b/nixos/tests/selinux/default.nix
@@ -105,7 +105,7 @@ in
           ExecStart = pkgs.writeShellScript "confined-secret-read" ''
             set -euo pipefail
             test "$(id -u)" -eq 0
-            cat /etc/ssh/ssh_host_ed25519_key
+            cat /etc/ssh/ssh_host_ecdsa_nistp521_key
           '';
         };
       };
@@ -132,9 +132,9 @@ in
             "setfilecon system_u:object_r:secret_t /var/lib/selinux-test/secret.txt"
         )
         machine.succeed(
-            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ed25519_key"
+            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ecdsa_nistp521_key"
         )
-        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ed25519_key").split()[-1]
+        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ecdsa_nistp521_key").split()[-1]
         assert label == "system_u:object_r:secret_t", f"unexpected xattr label: {label}"
 
     with subtest("systemd SELinuxContext= blocks root from reading SSH host key"):
