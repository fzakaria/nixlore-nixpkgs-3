From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.10.1 -> 0.12.1
Date: Wed, 28 Dec 2016 16:17:06 +0000
Message-ID: <21469.rc94049689@nixpkgs.nixlore.dev>
In-Reply-To: <21469.rc94048805@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev> <21469.rc94048805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469#discussion_r94049689
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -40,7 +44,178 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      mkdir -p $out/bin
> -    mv bin/* $out/bin
> +    mv bin/* $out/bin # */
> +  '';
> +
> +  passthru.updateScript = writeScript "update-packer" ''
> +    #!${bash}/bin/bash

I've tried to do it, but it wasn't able to catch all those extra deps that are specified in `vendor/vendor.json` in packer repository - resulting `.nix`-file contained only `packer` sources itself.
