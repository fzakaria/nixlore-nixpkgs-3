From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/55] vms module: be more explicit
Date: Sat, 10 Feb 2018 22:15:28 +0000
Message-ID: <34823.patch.a7f46f612c55@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/a7f46f612c5556da29845a2d3858fc01414da58a
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 1369c84fdaed..307872440fac 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -210,6 +210,7 @@ let
     boot.postBootCommands =
       concatMapStrings (chan:
         ''
+          echo "adding channel ${chan}"
           ${config.nix.package.out}/bin/nix-channel --add \
             ${cfg.machines.${name}.channels.${chan}} ${chan}
         ''
