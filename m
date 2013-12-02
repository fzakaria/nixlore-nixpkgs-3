From: "Arvin Moezzi" <moezzia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level.nix: kernelParams was always an empty string
Date: Mon, 02 Dec 2013 16:48:51 +0000
Message-ID: <1318.patch.2f65d5468891@nixpkgs.nixlore.dev>
In-Reply-To: <1318@nixpkgs.nixlore.dev>
References: <1318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1318/commits/2f65d5468891dcd9e6ca2c0678a4fb95afbb279d
X-GitHub-Login: urv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 4146cd8394a5..5854cbfaf9af 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -29,6 +29,7 @@ let
 
   systemBuilder =
     let
+      kernelParams = fold (x: y: x + " " + y ) "" config.boot.kernelParams;
       kernelPath = "${config.boot.kernelPackages.kernel}/" +
         "${config.system.boot.loader.kernelFile}";
     in ''
@@ -46,7 +47,7 @@ let
         ln -s ${kernelPath} $out/kernel
         ln -s ${config.system.modulesTree} $out/kernel-modules
 
-        echo -n "$kernelParams" > $out/kernel-params
+        echo -n ${kernelParams} > $out/kernel-params
 
         ln -s ${config.system.build.initialRamdisk}/initrd $out/initrd
 
