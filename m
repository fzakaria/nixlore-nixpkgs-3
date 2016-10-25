From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] additional fixes
Date: Tue, 25 Oct 2016 12:55:45 +0000
Message-ID: <19855.patch.2c53cdb437fa@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855/commits/2c53cdb437faf320a7b26b9a6444be2ada3f0c9c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/minimal-kernel.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
index 51df7e99453f..d83854b8472e 100644
--- a/nixos/modules/testing/minimal-kernel.nix
+++ b/nixos/modules/testing/minimal-kernel.nix
@@ -3,21 +3,9 @@
 with builtins;
 
 let
-  removeAttrs = e: k: filter (x: x."${k}" != e."${k}");
-
-  uniqueAttrs = list: key:
-    if list == [] then []
-    else
-      let
-        x = head list;
-        xs = uniqueAttrs (lib.drop 1 list) key;
-      in [x] ++ removeAttrs x key xs;
-
-  uniqueReqKernConfig = uniqueAttrs config.system.requiredKernelConfig "configLine";
-
   configfile = storePath (toFile "config" (lib.concatStringsSep "\n"
-    (map (getAttr "configLine") uniqueReqKernConfig))
-  );
+    (lib.unique (catAttrs "configLine" config.system.requiredKernelConfig))
+  ));
 
   origKernel = pkgs.buildLinux {
     inherit (pkgs.linux) src version;
@@ -35,7 +23,7 @@ let
     '';
   });
 
-   kernelPackages = pkgs.linuxPackagesFor kernel;
+   kernelPackages = pkgs.linuxPackagesFor origKernel;
 in {
   boot.kernelOverrides = kernelOverrides;
   boot.kernelPackages = kernelPackages;
