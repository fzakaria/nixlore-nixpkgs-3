From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/irqbalance: re-add multi-user.target
Date: Fri, 24 Jan 2020 23:37:38 +0000
Message-ID: <78448.patch.c24a2d3e32d8@nixpkgs.nixlore.dev>
In-Reply-To: <78448@nixpkgs.nixlore.dev>
References: <78448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78448/commits/c24a2d3e32d844d67f2155c7bf9c78ef42ebacf7
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise the service is never started by us.
---
 nixos/modules/services/hardware/irqbalance.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/irqbalance.nix b/nixos/modules/services/hardware/irqbalance.nix
index c07e35943f2c..c79e0eb83ece 100644
--- a/nixos/modules/services/hardware/irqbalance.nix
+++ b/nixos/modules/services/hardware/irqbalance.nix
@@ -15,6 +15,8 @@ in
 
     environment.systemPackages = [ pkgs.irqbalance ];
 
+    systemd.services.irqbalance.wantedBy = ["multi-user.target"];
+
     systemd.packages = [ pkgs.irqbalance ];
 
   };
