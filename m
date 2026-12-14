From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: stop recommending Ed25519 in option examples
Date: Mon, 14 Dec 2026 12:41:23 +0000
Message-ID: <602306.patch.ab9052d34773@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/ab9052d34773ace23714e5fc198c65706fc3c866
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align the documentation examples of programs.ssh, boot.initrd.network.ssh,
services.openssh and borgbackup with the algorithms that current guidance
prefers. Only text changes, no behavior change.

Assisted-by: Goose + Claude Sonnet 5.5
---
 nixos/modules/programs/ssh.nix                 | 12 ++++++------
 nixos/modules/services/backup/borgbackup.nix   |  4 ++--
 nixos/modules/services/networking/ssh/sshd.nix |  5 +++--
 nixos/modules/system/boot/initrd-ssh.nix       |  6 +++---
 4 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 8fa7fc473066..7674421b399e 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -127,8 +127,8 @@ in
         type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
-          "ssh-ed25519"
-          "ssh-rsa"
+          "ecdsa-sha2-nistp521"
+          "ecdsa-sha2-nistp384"
         ];
         description = ''
           Specifies the key lib.types that will be used for public key authentication.
@@ -139,8 +139,8 @@ in
         type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
-          "ssh-ed25519"
-          "ssh-rsa"
+          "ecdsa-sha2-nistp521"
+          "ecdsa-sha2-nistp384"
         ];
         description = ''
           Specifies the host key algorithms that the client wants to use in order of preference.
@@ -380,8 +380,8 @@ in
         type = lib.types.nullOr (lib.types.listOf lib.types.str);
         default = null;
         example = [
-          "curve25519-sha256@libssh.org"
-          "diffie-hellman-group-exchange-sha256"
+          "mlkem768x25519-sha256"
+          "sntrup761x25519-sha512"
         ];
         description = ''
           Specifies the available KEX (Key Exchange) algorithms.
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 5fe2694c513e..635cb7f62647 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -376,8 +376,8 @@ in
           };
         }
         { # Root backing each day up to a remote backup server. We assume that you have
-          #   * created a password less key: ssh-keygen -N "" -t ed25519 -f /path/to/ssh_key
-          #     best practices are: use -t ed25519, /path/to = /run/keys
+          #   * created a password less key: ssh-keygen -N "" -t ecdsa -b 384 -f /path/to/ssh_key
+          #     best practices are: use -t ecdsa -b 384, /path/to = /run/keys
           #   * the passphrase is in the file /run/keys/borgbackup_passphrase
           #   * you have initialized the repository manually
           paths = [ "/etc" "/home" ];
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index adfe56adde7e..b36a5bd27900 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -398,8 +398,9 @@ in
             openSSHFormat = true;
           }
           {
-            type = "ed25519";
-            path = "/etc/ssh/ssh_host_ed25519_key";
+            type = "ecdsa";
+            bits = 384;
+            path = "/etc/ssh/ssh_host_ecdsa_nistp384_key";
             comment = "key comment";
           }
         ];
diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index febd93d66f3c..76c677021f29 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -57,7 +57,7 @@ in
       default = [ ];
       example = [
         "/etc/secrets/initrd/ssh_host_rsa_key"
-        "/etc/secrets/initrd/ssh_host_ed25519_key"
+        "/etc/secrets/initrd/ssh_host_ecdsa_key"
       ];
       description = ''
         Specify SSH host keys to import into the initrd.
@@ -67,8 +67,8 @@ in
         as root:
 
         ```
-        ssh-keygen -t rsa -N "" -f /etc/secrets/initrd/ssh_host_rsa_key
-        ssh-keygen -t ed25519 -N "" -f /etc/secrets/initrd/ssh_host_ed25519_key
+        ssh-keygen -t rsa -b 4096 -N "" -f /etc/secrets/initrd/ssh_host_rsa_key
+        ssh-keygen -t ecdsa -b 521 -N "" -f /etc/secrets/initrd/ssh_host_ecdsa_key
         ```
 
         ::: {.warning}
