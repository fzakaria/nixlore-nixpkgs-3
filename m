From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add dependency: xorg.libX11
Date: Tue, 31 Oct 2017 19:00:06 +0000
Message-ID: <31052.patch.1f0de8696190@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052/commits/1f0de8696190d4bc4c6a2acb85c8e4c1211eaa81
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/patchwork/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/patchwork/default.nix b/pkgs/applications/networking/patchwork/default.nix
index 233b62ead47d..2f2d89f6fe76 100644
--- a/pkgs/applications/networking/patchwork/default.nix
+++ b/pkgs/applications/networking/patchwork/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, lib, fetchFromGitHub, nodePackages, callPackage }:
+{ stdenv, pkgs, lib, fetchFromGitHub, nodePackages, callPackage, xorg }:
 
 with stdenv.lib;
 
@@ -20,6 +20,8 @@ in nodePackages.buildNodePackage rec {
     sha256 = "1g7v0qhvgzpb050hf45pibp68qd67hnnry5npw58f4dvaxdd8yhd";
   };
 
+  buildInputs = [ xorg.libX11 ];
+
   meta = with lib; {
     description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB)";
     homepage = https://www.scuttlebutt.nz/;
