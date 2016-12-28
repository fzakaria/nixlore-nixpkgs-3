From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.10.1 -> 0.12.1
Date: Wed, 28 Dec 2016 16:26:34 +0000
Message-ID: <21469.rc94050786@nixpkgs.nixlore.dev>
In-Reply-To: <21469.rc94048805@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev> <21469.rc94048805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469#discussion_r94050786
X-GitHub-Login: kamilchm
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

ok, it's something inconsistent in packer vendor dir, it looks like it's half managed by `govendor` with not all deps checked in into its repo
