From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: apply-refact version has to match ghc
Date: Tue, 21 Apr 2020 01:51:09 +0000
Message-ID: <85617.rc411809769@nixpkgs.nixlore.dev>
In-Reply-To: <85617.patch.1c70da85f60b@nixpkgs.nixlore.dev>
References: <85617@nixpkgs.nixlore.dev> <85617.patch.1c70da85f60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85617#discussion_r411809769
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -91,4 +91,7 @@ self: super: {
>    # ghc versions prior to 8.8.x needs additional dependency to compile successfully.
>    ghc-lib-parser-ex = addBuildDepend super.ghc-lib-parser-ex self.ghc-lib-parser;
>  
> +  # Only 0.6 is compatible with ghc 8.6 https://hackage.haskell.org/package/apply-refact/changelog
> +  apply-refact = super.apply-refact_0_6_0_0;

Thanks for trying to fix this!

However, there are a couple things you'll need to fix up before this can be merged in:

First, Haskell-related PRs should generally be based on the `haskell-updates` branch (not `master`), and they should be targetting the `haskell-updates` branch here on GitHub (not `master`).  Please change this.

Second, this `apply-refact_0_6_0_0` derivation unfortunately does not currently exist.

If you do `nix repl /some/path/to/nixpkgs`, and then type `haskellPackages.apply-refact_0_6_0_0` (or `haskell.packages.ghc865.apply-refact_0_6_0_0`, you should see a message that the derivation can't be found.

However, there is a list of extra derivations to generate here:

https://github.com/NixOS/nixpkgs/blob/d8b7b590c7b1166fad48935d757c3ff10375c89a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2356-L2361

If you add something like 

```yaml
- apply-refact == 0.6.0.0
- apply-refact == 0.7.0.0
```

 to this list, then these new derivations will be generated next time the Haskell packages are regenerated.

I think I might have explained a little how this works here? https://discourse.nixos.org/t/haskellpackages-stm-containers-fails-to-build/5416/4
