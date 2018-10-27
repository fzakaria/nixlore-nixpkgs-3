From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 22:50:24 +0000
Message-ID: <49270.rc228728879@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.7c67829070db@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.7c67829070db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r228728879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -45,6 +58,17 @@ in
> [...]
> +      type = types.nullOr (types.enum pkgs.pinentry.flavours);
> +      example = "gtk2";
> +      description = ''
> +        Which pinentry interface to use. If not null, the path to the
> +        pinentry binary will be passed to gpg-agent via commandline and
> +        thus overrides the pinentry option in gpg-agent.conf in the user's
> +        home directory.
> +      '';

Maybe also mention the default behaviour.
