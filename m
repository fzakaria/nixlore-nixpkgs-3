From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Thu, 09 May 2019 09:24:40 +0000
Message-ID: <61067.rc282406062@nixpkgs.nixlore.dev>
In-Reply-To: <61067.patch.2c40da741630@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.patch.2c40da741630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r282406062
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -315,6 +315,245 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +    #
> +    # For instance, with the PureScript example above, callStack2nix is
> +    # convenient to use if you're working on a frontend project written in
> +    # PureScript, and you need the PureScript compiler available in your
> +    # environment.  However, callStack2nix should not be used if you want to
> +    # hack on the PureScript compiler itself.
> +    #
> +    # TODO: Currently this doesn't work for stack.yaml files that have extra-deps

@cdepillabout what is the unfortunate interaction? I'd be interested to using your work but need to address this restriction :)
