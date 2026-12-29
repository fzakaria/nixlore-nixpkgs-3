From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] frugally-deep: remove broken updater reference
Date: Tue, 29 Dec 2026 20:23:48 +0000
Message-ID: <609091.patch.aab96dc1a0b0@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/aab96dc1a0b0abd66aca99d81036416961cf9d36
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
