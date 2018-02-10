From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/55] vms module: sort -u closure
Date: Sat, 10 Feb 2018 22:15:35 +0000
Message-ID: <34823.patch.d7573114bccc@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/d7573114bccc9e24f46e9677ba14113dd493bd9f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 8b0f8f499aef..3f2aba2384e3 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -240,7 +240,7 @@ let
     pkgs.stdenv.mkDerivation {
       name = "references-vm-${name}";
       passAsFile = [ "buildCommand" ];
-      buildCommand = "grep '/nix/store' closure > $out";
+      buildCommand = "grep '/nix/store' closure | sort -u > $out";
       exportReferencesGraph = [ "closure" mcfg.config.system.build.toplevel ];
     };
 
