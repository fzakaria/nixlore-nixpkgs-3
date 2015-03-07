From: "Jesse Haber-Kucharsky" <jesse@haberkucharsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Samba: Fixed "syncPasswordsByPam".
Date: Sat, 07 Mar 2015 18:08:27 +0000
Message-ID: <6699.patch.5a1950d985cc@nixpkgs.nixlore.dev>
In-Reply-To: <6699@nixpkgs.nixlore.dev>
References: <6699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6699/commits/5a1950d985cceb63f385161def456d75d1a86886
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 8c79bf663d15..d6babb8e9a51 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -27,7 +27,7 @@ let
       [ global ]
       security = ${cfg.securityType}
       passwd program = /var/setuid-wrappers/passwd %u
-      pam password change = ${toString cfg.syncPasswordsByPam}
+      pam password change = ${if cfg.syncPasswordsByPam then "yes" else "no"}
       invalid users = ${toString cfg.invalidUsers}
 
       ${cfg.extraConfig}
