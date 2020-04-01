From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bank-holidays-england: unbroken
Date: Wed, 01 Apr 2020 17:00:42 +0000
Message-ID: <84001.r385777884@nixpkgs.nixlore.dev>
In-Reply-To: <84001@nixpkgs.nixlore.dev>
References: <84001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84001#pullrequestreview-385777884
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get it to build:
```
$ git diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e34126053df..639329a22ea 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1469,7 +1469,7 @@ self: super: {
   # 2020-03-31 - "..." it broke again. so here's a more complicated way -- kiwi
   matterhorn = super.matterhorn.override {
     brick-skylighting = self.brick-skylighting.override {
-      brick = self.brick_0_52_1.override {
+      brick = self.brick.override {
         vty = self.vty_5_28_2;
       };
     };
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index bdb222b6c99..c906b017858 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -36239,7 +36239,6 @@ self: {
        description = "Calculation of bank holidays in England and Wales";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};

   "banwords" = callPackage
```

also, please target master when doing this

haskell-updates is for @peti to use when doing large rebuilds from hackage
