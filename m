From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: fix syntax
Date: Thu, 02 Apr 2020 11:45:42 +0000
Message-ID: <84102.patch.e859cdaa0009@nixpkgs.nixlore.dev>
In-Reply-To: <84102@nixpkgs.nixlore.dev>
References: <84102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84102/commits/e859cdaa0009c298638191493c49befd9074c468
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The '' is interpreted as the end of the literal example, breaking
evaluation.

Follow-up to https://github.com/NixOS/nixpkgs/pull/83529.
---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 599a2cf7f20d..be661b201f0d 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -216,7 +216,7 @@ in {
         };
       }
       { # Root backing each day up to a remote backup server. We assume that you have
-        #   * created a password less key: ssh-keygen -N '' -t ed25519 -f /path/to/ssh_key
+        #   * created a password less key: ssh-keygen -N "" -t ed25519 -f /path/to/ssh_key
         #     best practices are: use -t ed25519, /path/to = /run/keys
         #   * the passphrase is in the file /run/keys/borgbackup_passphrase
         #   * you have initialized the repository manually
