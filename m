From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:41:23 +0000
Message-ID: <602306.patch.e018f4d1f4f2@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/e018f4d1f4f22d6e862a1ed218b7d58c46ccafe3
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
 .../doc/manual/release-notes/rl-2705.section.md  |  4 ++++
 nixos/modules/services/networking/ssh/sshd.nix   | 16 ++++++----------
 nixos/tests/openssh.nix                          |  4 ++--
 nixos/tests/selinux/default.nix                  |  6 +++---
 4 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c821dfb9d440..486ec2d60b7e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -37,6 +37,10 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- [](#opt-services.openssh.settings.KexAlgorithms) now only allows hybrid post-quantum key exchanges (`mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`), so that no classical-only key exchange can be negotiated. Clients without any of them (older than OpenSSH 8.5) can no longer connect by default.
+
+- The default [](#opt-services.openssh.hostKeys) no longer includes an Ed25519 key and now includes an ECDSA P-521 one (`/etc/ssh/ssh_host_ecdsa_key`) instead, preferring the strongest classical algorithm allowed by CNSA 1.0 (the RSA 4096 key stays as a fallback). Existing hosts will present a new host key, so clients may warn about a changed host key. To keep the old key, set `services.openssh.hostKeys` explicitly.
+
 - The `nix-builder` profile (used by the `darwin-builder`) now uses a fixed ECDSA P-521 host key instead of the fixed Ed25519 one. Clients that pin the old host key, for example through `nix.buildMachines.*.publicHostKey`, must be updated to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub`.
 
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
