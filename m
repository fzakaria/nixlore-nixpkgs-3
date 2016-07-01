From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galen: fix on nixos
Date: Fri, 01 Jul 2016 14:45:04 +0000
Message-ID: <16647.patch.6ed9cd9b00a6@nixpkgs.nixlore.dev>
In-Reply-To: <16647@nixpkgs.nixlore.dev>
References: <16647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16647/commits/6ed9cd9b00a6b0dfbb4986b75967e4cfa992ad9d
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overwritten phases omitted patchShebangs from being called so
the galen wrapper still contained `#!/usr/bin/bash`.
---
 pkgs/development/tools/galen/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/galen/default.nix b/pkgs/development/tools/galen/default.nix
index 3ee29f2267a5..4b02ece0962f 100644
--- a/pkgs/development/tools/galen/default.nix
+++ b/pkgs/development/tools/galen/default.nix
@@ -13,7 +13,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ unzip ];
-  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
 
   buildPhase = ''
   mkdir -p $out/bin
