From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Thu, 05 Jul 2018 11:36:47 +0000
Message-ID: <42781.rc200320437@nixpkgs.nixlore.dev>
In-Reply-To: <42781.patch.83bb835335b3@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev> <42781.patch.83bb835335b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#discussion_r200320437
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -477,6 +479,13 @@ rec {
>          passthru.buildArgs = args;
>          passthru.layer = layer;
>        } ''
> +        ${lib.optionalString useOutputHashAsTag ''
> +          outName="$(basename "$out")"
> +          outHash=$(echo "$outName" | cut -c-32)

I think `cut -d - -f 1` would be more resistant to change
