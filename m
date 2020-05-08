From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.rdf4h : build failed on missing dependencies
Date: Fri, 08 May 2020 01:37:57 +0000
Message-ID: <86345.c625581442@nixpkgs.nixlore.dev>
In-Reply-To: <86345@nixpkgs.nixlore.dev>
References: <86345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86345#issuecomment-625581442
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@koslambrou I was able to get this to at least start building on the `haskell-updates` branch at commit f5b9b44a9 with the following change:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4181f7dfc19..d377967cac8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1500,4 +1500,8 @@ self: super: {
     haskell-lsp = self.haskell-lsp_0_19_0_0;
   });
 
+  rdf4h = dontCheck (super.rdf4h.override {
+    algebraic-graphs = dontCheck (doJailbreak (self.callHackage "algebraic-graphs" "0.4" {}));
+  });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
```

This couldn't be merged in like this (since you can't use `self.callHackage` in nixpkgs because of IFD), but hopefully it will get you on the right track of figuring this out.

This fails because of MonadFail-related changes, so it doesn't look like rdf4h supports ghc-8.8.  I'd suggest opening a PR upstream that gets rdf4h to support ghc-8.8, and newer versions of `algebraic-graphs`.
