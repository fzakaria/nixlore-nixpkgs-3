From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "Revert "Fix syntax error in nixos/lib/build-vms.nix, introduced by 86c0f8c""
Date: Sun, 31 Aug 2014 19:30:11 +0000
Message-ID: <3908.patch.9a697d775ada@nixpkgs.nixlore.dev>
In-Reply-To: <3908@nixpkgs.nixlore.dev>
References: <3908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3908/commits/9a697d775adae3524a5ee214644c637c272ffc41
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2f697bf6931b24cdd428e22effbf6427a85afd42.
---
 nixos/lib/build-vms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index ba1895554096..50b3b424166b 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -52,7 +52,7 @@ rec {
                   [ { address = "192.168.${toString first}.${toString m.second}";
                       prefixLength = 24;
                   } ];
-                }
+                });
             in
             { key = "ip-address";
               config =
