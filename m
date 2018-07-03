From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Tue, 03 Jul 2018 06:20:31 +0000
Message-ID: <32629.rc199693986@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r199693986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -330,18 +357,77 @@ stdenv.mkDerivation ({
> [...]
> +      remove-references-to -t ${dataDir} "{}" \;
> +    ''}
> +
> +    ${optionalString enableSeparateDataOutput "mkdir -p ${dataDir}"}
> +    ${optionalString enableSeparateBinOutput "mkdir -p ${binDir} ${libexecDir}"}
> +    ${optionalString enableSeparateEtcOutput "mkdir -p ${etcDir}"}
> +
> +    ${optionalString (stdenv.isDarwin && enableSeparateBinOutput && ! hasLibOutput) ''

Is there a particular reason to do this on darwin only?

`happy` seems to [need](https://hydra.nixos.org/build/66728685/nixlog/1) something like this on linux.

Why not something like:

    configureFlags = drv.configureFlags or [] ++ optional (enableSeparateBinOutput && ! hasLibOutput) "--libdir=/var/empty";

That way we don't have to `remove-references-to` and it may (?) fail earlier. I'd rather replace it with an empty directory in the nix store though.
