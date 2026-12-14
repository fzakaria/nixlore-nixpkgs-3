From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:41:23 +0000
Message-ID: <602306.patch.a4b589c7dd87@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/a4b589c7dd879b3d269ea8774475ed10bee26fa4
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traffic captured today can be decrypted later by a quantum computer, so
the default key exchanges must all have a post-quantum component. Drop
the classical-only ones and keep the hybrid mlkem768x25519 and
sntrup761x25519 ones.

Ed25519 and P-256 are no longer advised for authentication. Replace the
default Ed25519 host key with ECDSA P-521, the first choice of the
CNSA 1.0 order of preference, and keep RSA 4096 as a fallback.

MT-17429

Assisted-by: Goose + Claude Sonnet 5.5
---
 .../manual/release-notes/rl-2705.section.md   | 19 +++++++++++++++++++
 .../modules/services/networking/ssh/sshd.nix  | 16 ++++++----------
 nixos/tests/openssh.nix                       |  4 ++--
 nixos/tests/selinux/default.nix               |  6 +++---
 nixos/tests/ssh-audit.nix                     | 18 ++++++++++++------
 5 files changed, 42 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 40976e479d68..249805044c9b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -37,6 +37,25 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- [](#opt-services.openssh.settings.KexAlgorithms) allows only hybrid post-quantum key exchanges by default: `mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`. Clients older than OpenSSH 8.5 cannot connect. To allow classical key exchanges again, set:
+
+  ```nix
+  { services.openssh.settings.KexAlgorithms = null; }
+  ```
+
+- The default [](#opt-services.openssh.hostKeys) replaces the Ed25519 key with an ECDSA P-521 key (`/etc/ssh/ssh_host_ecdsa_key`). The RSA 4096 and `mldsa44-ed25519` keys stay. Clients warn about a changed host key on existing hosts. To keep serving the Ed25519 key, add it to the list:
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
 - The `nix-builder` profile uses a fixed ECDSA P-521 host key instead of the fixed Ed25519 one. Update pinned host keys, for example `nix.buildMachines.*.publicHostKey`, to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub`.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 33ff36f47ca0..449ab98751b1 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -377,8 +377,9 @@ in
             path = "/etc/ssh/ssh_host_rsa_key";
           }
           {
-            type = "ed25519";
-            path = "/etc/ssh/ssh_host_ed25519_key";
+            type = "ecdsa";
+            bits = 521;
+            path = "/etc/ssh/ssh_host_ecdsa_key";
           }
           {
             type = "mldsa44-ed25519";
@@ -393,8 +394,9 @@ in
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
@@ -594,9 +596,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -606,9 +605,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 161191b6350c..04490171843d 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -499,8 +499,8 @@ in
             "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@server-no-sshd-with-key true",
             timeout=30
         )
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key")
-        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key.pub")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_key")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_key.pub")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key.pub")
         server_no_sshd_with_key.fail("pgrep sshd")
diff --git a/nixos/tests/selinux/default.nix b/nixos/tests/selinux/default.nix
index 547415d8003a..324e0f603d21 100644
--- a/nixos/tests/selinux/default.nix
+++ b/nixos/tests/selinux/default.nix
@@ -105,7 +105,7 @@ in
           ExecStart = pkgs.writeShellScript "confined-secret-read" ''
             set -euo pipefail
             test "$(id -u)" -eq 0
-            cat /etc/ssh/ssh_host_ed25519_key
+            cat /etc/ssh/ssh_host_ecdsa_key
           '';
         };
       };
@@ -132,9 +132,9 @@ in
             "setfilecon system_u:object_r:secret_t /var/lib/selinux-test/secret.txt"
         )
         machine.succeed(
-            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ed25519_key"
+            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ecdsa_key"
         )
-        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ed25519_key").split()[-1]
+        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ecdsa_key").split()[-1]
         assert label == "system_u:object_r:secret_t", f"unexpected xattr label: {label}"
 
     with subtest("systemd SELinuxContext= blocks root from reading SSH host key"):
diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
index 88232a9010d3..63dd5ec664dc 100644
--- a/nixos/tests/ssh-audit.nix
+++ b/nixos/tests/ssh-audit.nix
@@ -14,7 +14,17 @@ in
       networking.firewall.allowedTCPPorts = [
         sshAuditPort
       ];
-      services.openssh.enable = true;
+      services.openssh = {
+        enable = true;
+        # ssh-audit fails NIST curves and does not know ML-DSA keys
+        hostKeys = [
+          {
+            type = "rsa";
+            bits = 4096;
+            path = "/etc/ssh/ssh_host_rsa_key";
+          }
+        ];
+      };
       users.users."${sshUsername}" = {
         isNormalUser = true;
         openssh.authorizedKeys.keys = [
@@ -46,11 +56,7 @@ in
           "ssh-ed25519-cert-v01@openssh.com"
         ];
         kexAlgorithms = [
-          "curve25519-sha256"
-          "curve25519-sha256@libssh.org"
-          "diffie-hellman-group-exchange-sha256"
-          "diffie-hellman-group16-sha512"
-          "diffie-hellman-group18-sha512"
+          "mlkem768x25519-sha256"
           "sntrup761x25519-sha512@openssh.com"
         ];
         macs = [
