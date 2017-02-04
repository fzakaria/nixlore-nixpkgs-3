From: "Tim Jaeger" <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogs: fix error on push
Date: Sat, 04 Feb 2017 11:20:03 +0000
Message-ID: <22430.patch.83241c091dae@nixpkgs.nixlore.dev>
In-Reply-To: <22430@nixpkgs.nixlore.dev>
References: <22430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22430/commits/83241c091daec71b1848978a4886e5f8da0f268f
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing to gogs only works if the `gogs` user's shell is `bash`. For error and
solution, refer to [this SO thread](http://stackoverflow.com/a/22315659)
---
 nixos/modules/services/misc/gogs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index 09e5c4fe1ff1..ca8fc06e4835 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -208,6 +208,7 @@ in
         group = "gogs";
         home = cfg.stateDir;
         createHome = true;
+        shell = pkgs.bash;
       };
       extraGroups.gogs.gid = config.ids.gids.gogs;
     };
