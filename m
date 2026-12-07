From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/67] frugally-deep: remove broken updater reference
Date: Mon, 07 Dec 2026 13:05:50 +0000
Message-ID: <598757.patch.aab96dc1a0b0@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/aab96dc1a0b0abd66aca99d81036416961cf9d36
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130550.2lBIL_zskBtPrXIfy2IWNa22aEyZlyJ-AjoC-OXchD8@z>

Note:
- rocmPackages.miopen.passthru.tests.can-load-models requires exact
  version matches to function. Updating to latest will break that test
---
 pkgs/by-name/fr/frugally-deep/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
index 900bbb1b3995..968688197f2e 100644
--- a/pkgs/by-name/fr/frugally-deep/package.nix
+++ b/pkgs/by-name/fr/frugally-deep/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
       {
         frugally-deep = finalAttrs.finalPackage;
       };
-  passthru.updateScript = gitUpdater;
 
   meta = {
     description = "Header-only library for using Keras (TensorFlow) models in C++";
