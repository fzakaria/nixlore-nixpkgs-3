From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: env_keep TERMINFO for urxvt
Date: Sun, 04 May 2014 12:42:50 +0000
Message-ID: <2497.patch.204fc0a397e1@nixpkgs.nixlore.dev>
In-Reply-To: <2497@nixpkgs.nixlore.dev>
References: <2497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2497/commits/204fc0a397e17dc2c935350339e63898330504b5
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 956856c64995..6cfeac0d7dc8 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -62,6 +62,7 @@ in
         Defaults:root,%wheel env_keep+=NIX_CONF_DIR
         Defaults:root,%wheel env_keep+=NIX_PATH
         Defaults:root,%wheel env_keep+=TERMINFO_DIRS
+        Defaults:root,%wheel env_keep+=TERMINFO
 
         # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
         Defaults env_keep+=SSH_AUTH_SOCK
