From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/openssh: allow only hybrid post-quantum key exchanges
Date: Mon, 14 Dec 2026 12:41:23 +0000
Message-ID: <602306.patch.ab74c2bef7e2@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/ab74c2bef7e2483710ccdb56eb013af88fe73df6
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Classical key exchange is vulnerable to harvest-now-decrypt-later
attacks: traffic recorded today can be decrypted once a quantum
computer exists. Remove the classical-only algorithms from the
curated set: curve25519-sha256, curve25519-sha256@libssh.org and
diffie-hellman-group-exchange-sha256.

Keep mlkem768x25519-sha256, and sntrup761x25519-sha512 plus
sntrup761x25519-sha512@openssh.com so that clients older than
OpenSSH 9.9 can still connect. Both are hybrids with a classical
half, so they stay safe if ML-KEM or NTRU Prime ever breaks.

The client audited by the ssh-audit test uses the same algorithms.

Assisted-by: Goose (Claude Sonnet 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  6 ++++++
 nixos/modules/services/networking/ssh/sshd.nix    | 10 +++-------
 nixos/tests/ssh-audit.nix                         |  6 +-----
 3 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index d825d39366d4..af0a2b1601aa 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -96,6 +96,12 @@
 
 - The `nix-builder` profile uses a fixed ECDSA NIST P-521 host key instead of the fixed Ed25519 one. Update pinned host keys, for example `nix.buildMachines.*.publicHostKey`, to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub`.
 
+- [](#opt-services.openssh.settings.KexAlgorithms) allows only hybrid post-quantum key exchanges by default: `mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`. Sessions protected only by classical key exchange can be decrypted later, once a quantum computer exists. Clients older than OpenSSH 8.5 cannot connect. To allow classical key exchanges again, set:
+
+  ```nix
+  { services.openssh.settings.KexAlgorithms = null; }
+  ```
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index fe8d1ecac28a..adfe56adde7e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -599,9 +599,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -611,9 +608,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -621,7 +615,9 @@ in
                 description = ''
                   Allowed key exchange algorithms
 
-                  Defaults to a curated set of algorithms.
+                  Defaults to hybrid post-quantum algorithms only: `mlkem768x25519-sha256`
+                  and, for clients older than OpenSSH 9.9, `sntrup761x25519-sha512`.
+                  Classical-only key exchanges are not allowed.
                   Set enableRecommendedAlgorithms to false to use upstream's defaults.
                 '';
               };
diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
index 413db680eeb3..b2f163952eea 100644
--- a/nixos/tests/ssh-audit.nix
+++ b/nixos/tests/ssh-audit.nix
@@ -46,11 +46,7 @@ in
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
