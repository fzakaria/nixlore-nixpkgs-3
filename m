From: "bricewge" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix #30701
Date: Wed, 02 May 2018 17:36:51 +0000
Message-ID: <39872.patch.86844c7e375a@nixpkgs.nixlore.dev>
In-Reply-To: <39872@nixpkgs.nixlore.dev>
References: <39872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39872/commits/86844c7e375a24119445b1ce21fe59cc37af894c
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 7f09e8893c4d..137c3d610186 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -133,6 +133,7 @@ in {
             ReadOnlyDirectories = "/";
             ReadWriteDirectories = "/run/sshguard /var/lib/sshguard";
             RuntimeDirectory = "sshguard";
+            StateDirectory = "sshguard";
             CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
          };
       };
