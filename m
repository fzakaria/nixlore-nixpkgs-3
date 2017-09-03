From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice-vdagent module: start in foreground so logs are visible
Date: Sun, 03 Sep 2017 10:21:38 +0000
Message-ID: <28921.patch.1538ec00a879@nixpkgs.nixlore.dev>
In-Reply-To: <28921@nixpkgs.nixlore.dev>
References: <28921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28921/commits/1538ec00a87951b0914513dab31288daab8d8b73
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spice-vdagentd.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
index f322ba4cbd58..e569e0c79726 100644
--- a/nixos/modules/services/misc/spice-vdagentd.nix
+++ b/nixos/modules/services/misc/spice-vdagentd.nix
@@ -22,8 +22,7 @@ in
         mkdir -p "/var/run/spice-vdagentd/"
       '';
       serviceConfig = {
-        Type = "forking";
-        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd";
+        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd -d -x";
       };
     };
   };
