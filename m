From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Only add the route to the containers when not in a bridge
Date: Sun, 31 Jan 2016 21:26:38 +0000
Message-ID: <12736.patch.ece5949a8a75@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/ece5949a8a75dfca7634e9a1f5e280a83b179aef
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index dfd828db9099..b373e59897ab 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -285,7 +285,7 @@ in
                   ip link set dev $ifaceHost master $HOST_BRIDGE
                 fi
               fi
-              if [ -n "$LOCAL_ADDRESS" ]; then
+              if [ -n "$LOCAL_ADDRESS" -a -z "$HOST_BRIDGE" ]; then
                 ip route add $LOCAL_ADDRESS dev $ifaceHost
               fi
             fi
