From: "Sebastian Zivota" <sebastian.zivota@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: install package when module is enabled
Date: Fri, 17 Apr 2020 21:41:53 +0000
Message-ID: <85464.patch.b619f322d305@nixpkgs.nixlore.dev>
In-Reply-To: <85464@nixpkgs.nixlore.dev>
References: <85464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85464/commits/b619f322d305798bd02e3716b332acc6556ce802
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 08c912e0fcd4..7d3c601d6cd5 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -248,7 +248,7 @@ in
         };
 
         security.pam.services.samba = {};
-
+        environment.systemPackages = [ config.services.samba.package ];
       })
     ];
 
