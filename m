From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_custom should accept a list of kernel patches
Date: Sun, 11 Nov 2018 18:19:04 +0000
Message-ID: <50241.patch.247030f264b4@nixpkgs.nixlore.dev>
In-Reply-To: <50241@nixpkgs.nixlore.dev>
References: <50241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50241/commits/247030f264b47076937d42909a53ac08098112af
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfddbd965d13..68f016182240 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14577,9 +14577,9 @@ with pkgs;
   # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
   linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
 
-  linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true }:
+  linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true, kernelPatches ? [] }:
     recurseIntoAttrs (linuxPackagesFor (pkgs.linuxManualConfig {
-      inherit version src configfile stdenv allowImportFromDerivation;
+      inherit version src configfile stdenv allowImportFromDerivation kernelPatches;
     }));
 
   # This serves as a test for linuxPackages_custom
