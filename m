From: "Lane Seppala" <git@seppa.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix rebooting containers where resolv.conf is a symlink
Date: Fri, 27 Feb 2015 17:35:10 +0000
Message-ID: <6591.patch.4106a3b74efa@nixpkgs.nixlore.dev>
In-Reply-To: <6591@nixpkgs.nixlore.dev>
References: <6591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6591/commits/4106a3b74efa1631e28fc623f99468ff11f3ac36
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index ea6bc641dad8..018e79ae823b 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -212,7 +212,7 @@ in
               "/nix/var/nix/profiles/per-container/$INSTANCE" \
               "/nix/var/nix/gcroots/per-container/$INSTANCE"
 
-            cp -f /etc/resolv.conf "$root/etc/resolv.conf"
+            cp --remove-destination /etc/resolv.conf "$root/etc/resolv.conf"
 
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               extraFlags+=" --network-veth"
