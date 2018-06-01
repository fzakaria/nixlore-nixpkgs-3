From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/slurm: remove propagatedBuidInputs from slurmWrapped
Date: Fri, 01 Jun 2018 22:46:50 +0000
Message-ID: <41377.patch.d7412d0b1615@nixpkgs.nixlore.dev>
In-Reply-To: <41377@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377/commits/d7412d0b1615260fc84d346010bcfe6ed955d4aa
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedBuildInputs = [ cfg.package etcSlurm ]; had no effect
---
 nixos/modules/services/computing/slurm/slurm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index cf7fc8c75c1f..1e1c5bc9f035 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -186,8 +186,6 @@ in
       wrappedSlurm = pkgs.stdenv.mkDerivation {
         name = "wrappedSlurm";
 
-        propagatedBuildInputs = [ cfg.package etcSlurm ];
-
         builder = pkgs.writeText "builder.sh" ''
           source $stdenv/setup
           mkdir -p $out/bin
