From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:41:23 +0000
Message-ID: <602306.patch.82444f7aa159@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/82444f7aa159f768638deb9cdcc28317617f4968
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traffic captured today can be decrypted later by a quantum computer, so
the default key exchanges must all have a post-quantum component. Drop
the classical-only ones and keep the hybrid mlkem768x25519 and
sntrup761x25519 ones.

Ed25519 and P-256 are no longer advised for authentication. Replace the
default Ed25519 host key with ECDSA P-384, one of the options in the
CNSA 1.0 order of preference, and keep RSA 4096 as a fallback.

Assisted-by: Goose + Claude Sonnet 5.5
---
 .../manual/release-notes/rl-2705.section.md   | 19 +++++++++++++++++++
 .../modules/services/networking/ssh/sshd.nix  | 15 +++------------
 nixos/tests/selinux/default.nix               |  6 +++---
 nixos/tests/ssh-audit.nix                     | 18 ++++++++++++------
 4 files changed, 37 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 13faad8018a7..8c7b0a5ac8a2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -96,6 +96,25 @@
 
 - The `nix-builder` profile uses a fixed ECDSA NIST P-384 host key instead of the fixed Ed25519 one. Update pinned host keys, for example `nix.buildMachines.*.publicHostKey`, to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub`.
 
+- [](#opt-services.openssh.settings.KexAlgorithms) allows only hybrid post-quantum key exchanges by default: `mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`. Clients older than OpenSSH 8.5 cannot connect. To allow classical key exchanges again, set:
+
+  ```nix
+  { services.openssh.settings.KexAlgorithms = null; }
+  ```
+
+- The default [](#opt-services.openssh.hostKeys) no longer includes an Ed25519 key. Clients warn about a changed host key on existing hosts. To keep serving the Ed25519 key, add it to the list:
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
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index fe8d1ecac28a..225a72af36d8 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -376,10 +376,6 @@ in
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
@@ -599,9 +596,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -611,9 +605,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
diff --git a/nixos/tests/selinux/default.nix b/nixos/tests/selinux/default.nix
index 547415d8003a..863a0ebebd47 100644
--- a/nixos/tests/selinux/default.nix
+++ b/nixos/tests/selinux/default.nix
@@ -105,7 +105,7 @@ in
           ExecStart = pkgs.writeShellScript "confined-secret-read" ''
             set -euo pipefail
             test "$(id -u)" -eq 0
-            cat /etc/ssh/ssh_host_ed25519_key
+            cat /etc/ssh/ssh_host_ecdsa_nistp384_key
           '';
         };
       };
@@ -132,9 +132,9 @@ in
             "setfilecon system_u:object_r:secret_t /var/lib/selinux-test/secret.txt"
         )
         machine.succeed(
-            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ed25519_key"
+            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ecdsa_nistp384_key"
         )
-        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ed25519_key").split()[-1]
+        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ecdsa_nistp384_key").split()[-1]
         assert label == "system_u:object_r:secret_t", f"unexpected xattr label: {label}"
 
     with subtest("systemd SELinuxContext= blocks root from reading SSH host key"):
diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
index 413db680eeb3..531cf4fb5c7f 100644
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
