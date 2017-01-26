From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails to build
Date: Thu, 26 Jan 2017 23:20:51 +0000
Message-ID: <22047.c275545227@nixpkgs.nixlore.dev>
In-Reply-To: <22047@nixpkgs.nixlore.dev>
References: <22047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22047#issuecomment-275545227
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for filing an issue! I see you already filed the GHC 8 incompatibility upstream.

You could try the following patch:

```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0dc5b81..886a603 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2253,7 +2253,7 @@ in
 
 
   ihaskell = callPackage ../development/tools/haskell/ihaskell/wrapper.nix {
-    inherit (haskellPackages) ihaskell ghcWithPackages;
+    inherit (haskell.packages.ghc7103) ihaskell ghcWithPackages;
 
     ipython = python3.buildEnv.override {
       extraLibs = with python3Packages; [ ipython ipykernel jupyter_client notebook ];
```

but it'll require re-building substantial amounts of old code that are no longer being build by hydra. If it works we can apply the patch, otherwise I think I'd vote for removing the package. What do you think?
