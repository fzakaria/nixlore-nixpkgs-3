From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] additional fixes #3
Date: Tue, 25 Oct 2016 12:55:47 +0000
Message-ID: <19855.patch.00b7a81e0d10@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855/commits/00b7a81e0d104cc1940b1590913e078b42de7833
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/minimal-kernel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
index cd137d75bcf8..d0fc5addb1fa 100644
--- a/nixos/modules/testing/minimal-kernel.nix
+++ b/nixos/modules/testing/minimal-kernel.nix
@@ -3,9 +3,9 @@
 with builtins;
 
 let
-  configfile = storePath (toFile "config" (lib.concatStringsSep "\n"
+  configfile = storePath (toFile "config" ((lib.concatStringsSep "\n"
     (lib.unique (catAttrs "configLine" config.system.requiredKernelConfig))
-  ));
+  ) + "\n"));
 
   origKernel = pkgs.buildLinux {
     inherit (pkgs.linux) src version;
