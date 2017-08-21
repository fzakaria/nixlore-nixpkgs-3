From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 12:58:54 +0000
Message-ID: <27209.rc134225563@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.eb99d3a67095@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.eb99d3a67095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134225563
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -489,4 +492,40 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  zerobin = hasNoBinOutput super.zerobin;
> +
> +  # Override a number of packages with specific references to $out in their
> +  # derivations
> +  stack = overrideCabal super.stack (drv: {
> +    postInstall = ''
> +      exe=$bin/bin/stack
> +      mkdir -p $out/share/bash-completion/completions

Bash completions should go to `$bin` (so that they get installed to the user environment the same time as the binaries).
