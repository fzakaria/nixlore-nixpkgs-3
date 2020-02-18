From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint: Pin to crystal 0.30 to fix build
Date: Tue, 18 Feb 2020 00:44:28 +0000
Message-ID: <80392.patch.798524fba4fa@nixpkgs.nixlore.dev>
In-Reply-To: <80392@nixpkgs.nixlore.dev>
References: <80392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80392/commits/798524fba4fa2be7c4b59cc78e3f0e6f4759af1e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
index 5f72bd3649b1..5f6da1fd5b38 100644
--- a/pkgs/development/compilers/mint/default.nix
+++ b/pkgs/development/compilers/mint/default.nix
@@ -1,5 +1,5 @@
-{ lib, fetchFromGitHub, crystal, zlib, openssl_1_0_2, duktape, which, libyaml }:
-crystal.buildCrystalPackage rec {
+{ lib, fetchFromGitHub, crystal_0_30, zlib, openssl_1_0_2, duktape, which, libyaml }:
+crystal_0_30.buildCrystalPackage rec {
   version = "0.5.0";
   pname = "mint";
   src = fetchFromGitHub {
