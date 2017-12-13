From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] haskellPackages.happy: fix circular reference caused by separate bin
Date: Wed, 13 Dec 2017 10:19:55 +0000
Message-ID: <32629.patch.3dc06486cdc3@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/3dc06486cdc3af6c9975e55659f46748c7285359
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5c62612dff05..91bf32f8ac8b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -536,7 +536,10 @@ self: super: builtins.intersectAttrs super {
   # Has extra data files which are referred to from the binary output,
   # creating a store reference cycle. Putting data in separate output
   # solves the problem.
-  happy = overrideCabal super.happy (drv: { enableSeparateDataOutput = true; });
+  happy = overrideCabal super.happy (drv: {
+    enableSeparateDataOutput = true;
+    configureFlags = drv.configureFlags or [] ++ ["--libdir=/var/empty"];
+   });
 
   # Override a number of packages with specific references to $out in their
   # derivations
