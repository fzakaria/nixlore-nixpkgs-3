From: "Pascal Bach" <pasci.bach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-upgrade: add proxy support
Date: Tue, 22 Aug 2017 08:33:01 +0000
Message-ID: <28460.patch.2d54a8d8bd92@nixpkgs.nixlore.dev>
In-Reply-To: <28460@nixpkgs.nixlore.dev>
References: <28460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28460/commits/2d54a8d8bd92ea1724261087cdc386fc6b9114ce
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the proxy variables so that auto upgrade works behind a proxy.
---
 nixos/modules/installer/tools/auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/auto-upgrade.nix b/nixos/modules/installer/tools/auto-upgrade.nix
index a4d4f16d1d96..7b756b70e2fc 100644
--- a/nixos/modules/installer/tools/auto-upgrade.nix
+++ b/nixos/modules/installer/tools/auto-upgrade.nix
@@ -76,7 +76,7 @@ let cfg = config.system.autoUpgrade; in
       environment = config.nix.envVars //
         { inherit (config.environment.sessionVariables) NIX_PATH;
           HOME = "/root";
-        };
+        } // config.networking.proxy.envVars;
 
       path = [ pkgs.gnutar pkgs.xz.bin config.nix.package.out ];
 
