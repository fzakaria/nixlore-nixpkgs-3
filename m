From: "Evgeny Egorochkin" <phreedom@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] virtualization/azure: turn off verbose logging
Date: Sun, 10 Apr 2016 18:44:56 +0000
Message-ID: <14575.patch.e86c38f9b3ef@nixpkgs.nixlore.dev>
In-Reply-To: <14575@nixpkgs.nixlore.dev>
References: <14575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14575/commits/e86c38f9b3efe60aedfe9b79199d12c01327985f
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index 9ee4d9cf8d56..eedf115ee150 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -6,7 +6,6 @@ with lib;
 
   require = [ ./azure-agent.nix ];
   virtualisation.azure.agent.enable = true;
-  virtualisation.azure.agent.verboseLogging = true;
 
   boot.kernelParams = [ "console=ttyS0" "earlyprintk=ttyS0" "rootdelay=300" "panic=1" "boot.panic_on_fail" ];
   boot.initrd.kernelModules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
