From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Thu, 28 Jan 2021 02:13:55 +0000
Message-ID: <78967.rc565772880@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564345311@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564345311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r565772880
X-GitHub-Login: infinisil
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

They are indeed writable. Perhaps I could create /home/user/outputs/* again, symlinking into the store
