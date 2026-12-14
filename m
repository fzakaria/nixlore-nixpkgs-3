From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nix-builder: use an ECDSA P-521 host key
Date: Mon, 14 Dec 2026 12:41:22 +0000
Message-ID: <602306.patch.7e98daf67fff@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/7e98daf67fffe227db479dab26ebced97ad28254
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ed25519 is not recommended anymore for new keys, and the profile only
shipped a fixed Ed25519 host key. Replace it with a fixed ECDSA P-521
one, the first choice of the CNSA 1.0 order of preference.

Mark the host key list with mkDefault so that users defining their own
hostKeys replace it instead of adding to it.

MT-17429

Assisted-by: Goose + Claude Sonnet 5.5
---
 .../doc/manual/release-notes/rl-2705.section.md |  2 ++
 nixos/modules/profiles/keys/ssh_host_ecdsa_key  | 12 ++++++++++++
 .../profiles/keys/ssh_host_ecdsa_key.pub        |  1 +
 .../modules/profiles/keys/ssh_host_ed25519_key  |  7 -------
 .../profiles/keys/ssh_host_ed25519_key.pub      |  1 -
 nixos/modules/profiles/nix-builder.nix          | 17 +++++++++++++----
 6 files changed, 28 insertions(+), 12 deletions(-)
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_key
 create mode 100644 nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key
 delete mode 100644 nixos/modules/profiles/keys/ssh_host_ed25519_key.pub

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..c821dfb9d440 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -37,6 +37,8 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- The `nix-builder` profile (used by the `darwin-builder`) now uses a fixed ECDSA P-521 host key instead of the fixed Ed25519 one. Clients that pin the old host key, for example through `nix.buildMachines.*.publicHostKey`, must be updated to the key in `nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub`.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_key b/nixos/modules/profiles/keys/ssh_host_ecdsa_key
new file mode 100644
index 000000000000..1f89c25de938
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_key
@@ -0,0 +1,12 @@
+-----BEGIN OPENSSH PRIVATE KEY-----
+b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAArAAAABNlY2RzYS
+1zaGEyLW5pc3RwNTIxAAAACG5pc3RwNTIxAAAAhQQAWyGf3XsFyoGUMWnbyS1uxjaPkuOZ
+K0IXwwEhENWUTxT31tMfM0Ubindm9DizhNhHAM+Wp8/imRBDjMgwNfvr8mkBNvazSMnMiG
+iUEGxYn68YXFGRbP5yXyCnxg6D4qgMrIUVWRXAG8ElC6uzi2cVdavagWZLRTyCsCxsCy5J
+CQDV4BMAAAEIOinb2Top29kAAAATZWNkc2Etc2hhMi1uaXN0cDUyMQAAAAhuaXN0cDUyMQ
+AAAIUEAFshn917BcqBlDFp28ktbsY2j5LjmStCF8MBIRDVlE8U99bTHzNFG4p3ZvQ4s4TY
+RwDPlqfP4pkQQ4zIMDX76/JpATb2s0jJzIholBBsWJ+vGFxRkWz+cl8gp8YOg+KoDKyFFV
+kVwBvBJQurs4tnFXWr2oFmS0U8grAsbAsuSQkA1eATAAAAQgGoHssOqhbzN6PdMbBG3o6U
+kzQLcdNLwz4Q9DCEqdUEwSnbIAufeuFSfHHlHyffdp3VuXbvo3EOQpVqc1pW6/vl+AAAAA
+pyb290QG5peG9z
+-----END OPENSSH PRIVATE KEY-----
diff --git a/nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub b/nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub
new file mode 100644
index 000000000000..8ee3b02f91a3
--- /dev/null
+++ b/nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub
@@ -0,0 +1 @@
+ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBABbIZ/dewXKgZQxadvJLW7GNo+S45krQhfDASEQ1ZRPFPfW0x8zRRuKd2b0OLOE2EcAz5anz+KZEEOMyDA1++vyaQE29rNIycyIaJQQbFifrxhcUZFs/nJfIKfGDoPiqAyshRVZFcAbwSULq7OLZxV1q9qBZktFPIKwLGwLLkkJANXgEw== root@nixos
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
index 377ca093f460..e5726de2782d 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -102,19 +102,28 @@ in
     documentation.enable = false;
 
     environment.etc = {
-      "ssh/ssh_host_ed25519_key" = {
+      # Test-only key, public on purpose: never use it on a real host.
+      "ssh/ssh_host_ecdsa_key" = {
         mode = "0600";
 
-        source = ./keys/ssh_host_ed25519_key;
+        source = ./keys/ssh_host_ecdsa_key;
       };
 
-      "ssh/ssh_host_ed25519_key.pub" = {
+      "ssh/ssh_host_ecdsa_key.pub" = {
         mode = "0644";
 
-        source = ./keys/ssh_host_ed25519_key.pub;
+        source = ./keys/ssh_host_ecdsa_key.pub;
       };
     };
 
+    services.openssh.hostKeys = lib.mkDefault [
+      {
+        type = "ecdsa";
+        bits = 521;
+        path = "/etc/ssh/ssh_host_ecdsa_key";
+      }
+    ];
+
     # The linux builder is a lightweight VM for remote building; not evaluation.
     nix.channel.enable = false;
 
