From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Mon, 09 Jul 2018 10:56:39 +0000
Message-ID: <42657.rc200960976@nixpkgs.nixlore.dev>
In-Reply-To: <42657.patch.7fc129f42a85@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev> <42657.patch.7fc129f42a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#discussion_r200960976
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -658,7 +658,7 @@ self: super: {
>    }));
>  
>    # Need newer versions of their dependencies than the ones we have in LTS-11.x.
> -  cabal2nix = super.cabal2nix.overrideScope (self: super: { hpack = addTestToolDepend (self.hpack_0_28_2) self.hspec-discover; hackage-db = self.hackage-db_2_0_1; });
> +  cabal2nix = appendCompletions ["cabal2nix"] (super.cabal2nix.overrideScope (self: super: { hpack = addTestToolDepend (self.hpack_0_28_2) self.hspec-discover; hackage-db = self.hackage-db_2_0_1; }));

Please note that `cabal2nix` (and some other tools) have similar overrides already in `pkgs/top-level/all-packages.nix` and elsewhere, so we have to make sure those are removed as part of this PR:

~~~
$ grep -R -- --bash-completion-script pkgs
pkgs/development/haskell-modules/hackage-packages.nix:         $exe --bash-completion-script $exe >$out/share/bash-completion/completions/stack
pkgs/top-level/all-packages.nix:      $exe --bash-completion-script $exe >$out/share/bash-completion/completions/${drv.pname}
~~~
