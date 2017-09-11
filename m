From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.gitolite: Add RequiresMountsFor unit option ...
Date: Mon, 11 Sep 2017 19:10:35 +0000
Message-ID: <29247.patch.4c4f73c0ebff@nixpkgs.nixlore.dev>
In-Reply-To: <29247@nixpkgs.nixlore.dev>
References: <29247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29247/commits/4c4f73c0ebffdf5b4b81b4c4b0ad861281d4222a
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to ensure that the filesystem where `dataDir` resides is mounted when we do initialization or upgrade.
---
 nixos/modules/services/misc/gitolite.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
index 5012bed0c422..3b65bbab571c 100644
--- a/nixos/modules/services/misc/gitolite.nix
+++ b/nixos/modules/services/misc/gitolite.nix
@@ -70,6 +70,7 @@ in
     systemd.services."gitolite-init" = {
       description = "Gitolite initialization";
       wantedBy    = [ "multi-user.target" ];
+      unitConfig.RequiresMountsFor = cfg.dataDir;
 
       serviceConfig.User = "${cfg.user}";
       serviceConfig.Type = "oneshot";
