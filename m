From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 26 Jan 2021 08:58:02 +0000
Message-ID: <78967.rc564345311@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564345311
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -866,4 +868,77 @@ rec {
> [...]
> +        ln -s ${bashInteractive}/bin/sh $out/bin/sh
> +        ln -s ${coreutils}/bin/env $out/usr/bin/env
> +        cp "$profilePath" $out/etc/profile
> +        ln -s "${cacert}/etc/ssl/certs/ca-bundle.crt" $out/etc/ssl/certs/ca-certificates.crt
> +      '';
> +
> +      # A mapping from output name to the nix store path where they should end up
> +      outputPaths = lib.genAttrs drv.outputs (output: builtins.unsafeDiscardStringContext drv.${output}.outPath);

Are these paths writable in the store?
We should have a test case for this as well.

It would be nice to have symlinks to these paths in a fixed location for derived images to use.
