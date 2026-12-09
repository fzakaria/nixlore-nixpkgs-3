From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc1001: init at 10.0.1alpha2
Date: Wed, 09 Dec 2026 05:53:18 +0000
Message-ID: <589534.rc4852207795@nixpkgs.nixlore.dev>
In-Reply-To: <589534.patch.e72d5808adf0@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev> <589534.patch.e72d5808adf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534#discussion_r4852207795
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209055318.zhbit2U6XC3vf_4na_5lLgBpzlpnooQvvaVK5yXtj3c@z>

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -327,6 +335,11 @@ in
>          ghc = bh.compiler.ghc9142;
>          compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.14.x.nix { };
>        };
> +      ghc1001 = callPackage ../development/haskell-modules {
> +        buildHaskellPackages = bh.packages.ghc1001;
> +        ghc = bh.compiler.ghc1000;

This should be bh.compiler.ghc1001
