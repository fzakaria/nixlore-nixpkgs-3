From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deepOverride for haskell-ng stalls for a minute then kills the evaluator
Date: Thu, 08 Jan 2015 16:56:36 +0000
Message-ID: <5643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5643
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch against master:

``` diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/de
velopment/haskell-modules/configuration-common.nix
index b60dcef..f378f71 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -39,6 +39,14 @@ self: super: {
   active = overrideCabal super.active (drv: { jailbreak = true; });
   aeson-utils = overrideCabal super.aeson-utils (drv: { jailbreak = true; });
   Agda = overrideCabal super.Agda (drv: { jailbreak = true; noHaddock = true; }
);
+  amazonka-core = super.amazonka-core.deepOverride rec {
+    transformers = self.transformers_0_4_2_0;
+    mtl = self.mtl_2_2_1.override {
+      inherit transformers;
+    };
+    time = self.time_1_5_0_1;
+    nats = self.nats_0_2;
+  };
   amqp = overrideCabal super.amqp (drv: { doCheck = false; });
   arbtt = overrideCabal super.arbtt (drv: { jailbreak = true; });
   ariadne = overrideCabal super.ariadne (drv: { doCheck = false; });
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/develo
pment/haskell-modules/hackage-packages.nix
index a0793d3..6317e86 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -79370,6 +79370,20 @@ self: {
        license = stdenv.lib.licenses.bsd3;
      }) {};

+  "nats_0_2" = callPackage
+    ({ mkDerivation, base, hashable }:
+     mkDerivation {
+       pname = "nats";
+       version = "0.2";
+       sha256 = "05skqs5ahbrnwlsxjihkvmsw0n49k9mqdhrv9nqh4dmd1j622r73";
+       editedCabalFile = "e401a5253358858109c85e8f17a4b63e7dd86b59cc77ac4baa6a421b6645b439";
+       buildDepends = [ base hashable ];
+       configureFlags = [ "-fhashable" ];
+       homepage = "http://github.com/ekmett/nats/";
+       description = "Natural numbers";
+       license = stdenv.lib.licenses.bsd3;
+     }) {};
+
   "nats" = callPackage
     ({ mkDerivation, base, hashable }:
      mkDerivation {
```

I get:

> $ time nix-instantiate -A haskellngPackages.amazonka-core
> Killed
> 
> real  0m53.051s
> user  0m34.883s
> sys   0m5.236s

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5643
