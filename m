From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/80] Require sysctl before network startup
Date: Thu, 23 May 2019 20:55:03 +0000
Message-ID: <61972.patch.994ec9752886@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/994ec9752886267c5713241be70f399a9fe7675e
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index b4861cafb298..d5aca4e250c0 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -148,7 +148,7 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
           ${pkgs.nettools}/bin/ifconfig lo up
         '';
         requires = map (i: "network-link-${i.name}")
-          (attrValues config.networking.interfaces);
+          (attrValues config.networking.interfaces) ++ [ "sysctl" ];
         softRequires = [ "firewall" ];
       };
       runit.services.network-online = {
