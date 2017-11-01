From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux-beagleboard: fix features per 8525b78.
Date: Wed, 01 Nov 2017 21:59:39 +0000
Message-ID: <31110.patch.e2349d2e997f@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110/commits/e2349d2e997f3b66ea1938580322bc4d59b98b99
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-beagleboard.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
index 42024a87b879..b0d9f04efc84 100644
--- a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
+++ b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
@@ -17,10 +17,9 @@ import ./generic.nix (args // rec {
 
   kernelPatches = args.kernelPatches;
 
-  features.iwlwifi = true;
-  features.efiBootStub = true;
-  features.needsCifsUtils = true;
-  features.netfilterRPFilter = true;
+  features = {
+    efiBootStub = false;
+  } // (args.features or {});
 
   extraMeta.hydraPlatforms = [];
 } // (args.argsOverride or {}))
