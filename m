From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nix-builder: use a fixed ECDSA NIST P-521 host key
Date: Mon, 14 Dec 2026 12:41:22 +0000
Message-ID: <602306.patch.4f21677839d7@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/4f21677839d7f75b8d43e4912ddc291f65cca6b3
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The profile shipped a fixed Ed25519 host key. Ed25519 is not a
NIST/CNSA approved curve, and the profile is meant for CI builders that
should not rely on it.

Ship a fixed ECDSA NIST P-521 host key instead. P-521 is the highest
priority fallback in the CNSA suite. The key is public on purpose and
must never be used on a real host.

The host key is defined with mkDefault so users can still override it.

Assisted-by: Goose (Claude Sonnet 5.5)
---
 .../doc/manual/release-notes/rl-2705.section.md |  2 ++
 .../profiles/keys/ssh_host_ecdsa_nistp521_key   | 12 ++++++++++++
 .../keys/ssh_host_ecdsa_nistp521_key.pub        |  1 +
 .../modules/profiles/keys/ssh_host_ed25519_key  |  7 -------
 .../profiles/keys/ssh_host_ed25519_key.pub      |  1 -
 nixos/modules/profiles/nix-builder.nix          | 17 +++++++++++++----
 6 files changed, 28 insertions(+), 12 deletions(-)
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key.pub

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 827c6945e3ca..d825d39366d4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -94,6 +94,8 @@
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
+- The `nix-builder` profile uses a fixed ECDSA NIST P-521 host key instead of the fixed Ed25519 one. Update pinned host keys, for example `nix.buildMachines.*.publicHostKey`, to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub`.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key
new file mode 100644
index 000000000000..ef7aab505947
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key
@@ -0,0 +1,12 @@
+-----BEGIN OPENSSH PRIVATE KEY-----
+b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAArAAAABNlY2RzYS
+1zaGEyLW5pc3RwNTIxAAAACG5pc3RwNTIxAAAAhQQACbo8fVOd4486KIGe4aYedhz3TqKJ
+9pVmn0laYVLYvYimsU1y5MP/YVGhB4ke8SibYgCt8NI4BG/3A1ntrE0KVnIBunVC2+ijXf
+JWv/LuchWbkP+HX28L4L211Eij3Q0pLOIjHo0jTLnkBvNLX1vAgIhm/+EbsR8RMK8wKfid
+FQxywhEAAAEIbSyke20spHsAAAATZWNkc2Etc2hhMi1uaXN0cDUyMQAAAAhuaXN0cDUyMQ
+AAAIUEAAm6PH1TneOPOiiBnuGmHnYc906iifaVZp9JWmFS2L2IprFNcuTD/2FRoQeJHvEo
+m2IArfDSOARv9wNZ7axNClZyAbp1Qtvoo13yVr/y7nIVm5D/h19vC+C9tdRIo90NKSziIx
+6NI0y55AbzS19bwICIZv/hG7EfETCvMCn4nRUMcsIRAAAAQgGaRQo3jPBhqtapRFXvDKut
+aAFLRpGacM8LaFtXR8nXaO+B09/gITe0GyhPyjxAx5+ssjrS0yuzDTgBBaWmywmTbQAAAA
+pyb290QG5peG9z
+-----END OPENSSH PRIVATE KEY-----
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub
new file mode 100644
index 000000000000..6adbe81e3619
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub
@@ -0,0 +1 @@
+ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBAAJujx9U53jjzoogZ7hph52HPdOoon2lWafSVphUti9iKaxTXLkw/9hUaEHiR7xKJtiAK3w0jgEb/cDWe2sTQpWcgG6dULb6KNd8la/8u5yFZuQ/4dfbwvgvbXUSKPdDSks4iMejSNMueQG80tfW8CAiGb/4RuxHxEwrzAp+J0VDHLCEQ== root@nixos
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
index 377ca093f460..3e5b89ee2400 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -102,16 +102,17 @@ in
     documentation.enable = false;
 
     environment.etc = {
-      "ssh/ssh_host_ed25519_key" = {
+      # Test-only key, public on purpose: never use it on a real host.
+      "ssh/ssh_host_ecdsa_nistp521_key" = {
         mode = "0600";
 
-        source = ./keys/ssh_host_ed25519_key;
+        source = ./keys/ssh_host_ecdsa_nistp521_key;
       };
 
-      "ssh/ssh_host_ed25519_key.pub" = {
+      "ssh/ssh_host_ecdsa_nistp521_key.pub" = {
         mode = "0644";
 
-        source = ./keys/ssh_host_ed25519_key.pub;
+        source = ./keys/ssh_host_ecdsa_nistp521_key.pub;
       };
     };
 
@@ -159,6 +160,14 @@ in
         enable = true;
 
         authorizedKeysFiles = [ "${keysDirectory}/%u_${keyType}.pub" ];
+
+        hostKeys = lib.mkDefault [
+          {
+            type = "ecdsa";
+            bits = 521;
+            path = "/etc/ssh/ssh_host_ecdsa_nistp521_key";
+          }
+        ];
       };
     };
 
