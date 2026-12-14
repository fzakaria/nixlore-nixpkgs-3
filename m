From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nix-builder: use an ECDSA P-384 host key
Date: Mon, 14 Dec 2026 12:41:22 +0000
Message-ID: <602306.patch.09e5edc740f8@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/09e5edc740f8ec96887644895c70de2f8a4880cc
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ed25519 is not recommended anymore for new keys, and the profile only
shipped a fixed Ed25519 host key. Replace it with a fixed ECDSA P-384
one, following the CNSA 1.0 order of preference.

Mark the host key list with mkDefault so that users defining their own
hostKeys replace it instead of adding to it.

Assisted-by: Goose + Claude Sonnet 5.5
---
 .../doc/manual/release-notes/rl-2705.section.md |  2 ++
 .../profiles/keys/ssh_host_ecdsa_nistp384_key   | 10 ++++++++++
 .../keys/ssh_host_ecdsa_nistp384_key.pub        |  1 +
 .../modules/profiles/keys/ssh_host_ed25519_key  |  7 -------
 .../profiles/keys/ssh_host_ed25519_key.pub      |  1 -
 nixos/modules/profiles/nix-builder.nix          | 17 +++++++++++++----
 6 files changed, 26 insertions(+), 12 deletions(-)
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key.pub

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 827c6945e3ca..13faad8018a7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -94,6 +94,8 @@
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
+- The `nix-builder` profile uses a fixed ECDSA NIST P-384 host key instead of the fixed Ed25519 one. Update pinned host keys, for example `nix.buildMachines.*.publicHostKey`, to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub`.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key
new file mode 100644
index 000000000000..a71bc7fad0c1
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key
@@ -0,0 +1,10 @@
+-----BEGIN OPENSSH PRIVATE KEY-----
+b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAiAAAABNlY2RzYS
+1zaGEyLW5pc3RwMzg0AAAACG5pc3RwMzg0AAAAYQQCmwzK9iYBifuGvOwuWRzBQBlWt/5j
+WH2kU8uQUueekHUt6XJ8mdl898xe/dPQ0tKatY2bCJagkkEz/R1aaDLEA6qM5iYo+8cB6A
+OQNusev/vAuhLpRGua/jYuMvPtnecAAADYwCy5b8AsuW8AAAATZWNkc2Etc2hhMi1uaXN0
+cDM4NAAAAAhuaXN0cDM4NAAAAGEEApsMyvYmAYn7hrzsLlkcwUAZVrf+Y1h9pFPLkFLnnp
+B1LelyfJnZfPfMXv3T0NLSmrWNmwiWoJJBM/0dWmgyxAOqjOYmKPvHAegDkDbrHr/7wLoS
+6URrmv42LjLz7Z3nAAAAMQCNakB4vKsI1sSjoc15kuKHCfpxL6Jj/INHXePGItEqpTw7UK
+r32GFX7B+qJiP8DJoAAAAKcm9vdEBuaXhvcwECAwQF
+-----END OPENSSH PRIVATE KEY-----
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub
new file mode 100644
index 000000000000..5c3c8e6bef65
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp384_key.pub
@@ -0,0 +1 @@
+ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBAKbDMr2JgGJ+4a87C5ZHMFAGVa3/mNYfaRTy5BS556QdS3pcnyZ2Xz3zF7909DS0pq1jZsIlqCSQTP9HVpoMsQDqozmJij7xwHoA5A26x6/+8C6EulEa5r+Ni4y8+2d5w== root@nixos
diff --git a/nixos/modules/profiles/keys/ssh_host_ed25519_key b/nixos/modules/profiles/keys/ssh_host_ed25519_key
deleted file mode 100644
index b18489795369..000000000000
--- a/nixos/modules/profiles/keys/ssh_host_ed25519_key
+++ /dev/null
@@ -1,7 +0,0 @@
------BEGIN OPENSSH PRIVATE KEY-----
-b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
-QyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmwAAAJASuMMnErjD
-JwAAAAtzc2gtZWQyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmw
-AAAEDIN2VWFyggtoSPXcAFy8dtG1uAig8sCuyE21eMDt2GgJBWcxb/Blaqt1auOtE+F8QU
-WrUotiC5qBJ+UuEWdVCbAAAACnJvb3RAbml4b3MBAgM=
------END OPENSSH PRIVATE KEY-----
diff --git a/nixos/modules/profiles/keys/ssh_host_ed25519_key.pub b/nixos/modules/profiles/keys/ssh_host_ed25519_key.pub
deleted file mode 100644
index 2c45826715fc..000000000000
--- a/nixos/modules/profiles/keys/ssh_host_ed25519_key.pub
+++ /dev/null
@@ -1 +0,0 @@
-ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJBWcxb/Blaqt1auOtE+F8QUWrUotiC5qBJ+UuEWdVCb root@nixos
diff --git a/nixos/modules/profiles/nix-builder.nix b/nixos/modules/profiles/nix-builder.nix
index 377ca093f460..ca46d77d9b78 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -102,16 +102,17 @@ in
     documentation.enable = false;
 
     environment.etc = {
-      "ssh/ssh_host_ed25519_key" = {
+      # Test-only key, public on purpose: never use it on a real host.
+      "ssh/ssh_host_ecdsa_nistp384_key" = {
         mode = "0600";
 
-        source = ./keys/ssh_host_ed25519_key;
+        source = ./keys/ssh_host_ecdsa_nistp384_key;
       };
 
-      "ssh/ssh_host_ed25519_key.pub" = {
+      "ssh/ssh_host_ecdsa_nistp384_key.pub" = {
         mode = "0644";
 
-        source = ./keys/ssh_host_ed25519_key.pub;
+        source = ./keys/ssh_host_ecdsa_nistp384_key.pub;
       };
     };
 
@@ -159,6 +160,14 @@ in
         enable = true;
 
         authorizedKeysFiles = [ "${keysDirectory}/%u_${keyType}.pub" ];
+
+        hostKeys = lib.mkDefault [
+          {
+            type = "ecdsa";
+            bits = 384;
+            path = "/etc/ssh/ssh_host_ecdsa_nistp384_key";
+          }
+        ];
       };
     };
 
