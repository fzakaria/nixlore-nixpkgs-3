From: "bricewge" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] sshguard: service creates /var/lib/sshguard
Date: Tue, 05 Jun 2018 11:49:13 +0000
Message-ID: <41482.patch.30c90bfed261@nixpkgs.nixlore.dev>
In-Reply-To: <41482@nixpkgs.nixlore.dev>
References: <41482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41482/commits/30c90bfed261eb3b946dc55312f88bc4cdcdc5e1
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21b926003d50f2f2365f234b9a0bf911607287d2)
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
