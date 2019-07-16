From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:32:19 +0000
Message-ID: <64309.rc304032817@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304032817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +      description = ''
> +        Clight derivation to use.
> +      '';
> +    };
> +
> +    clightd = mkOption {
> +      type = types.package;
> +      default = pkgs.clightd;

I'm not sure if it makes sense to have options for this, considering that there's only one version of clight, which can be overridden with overlays anyways. But people have differing opinions on this (see https://github.com/NixOS/nixpkgs/issues/50476). We can always add such options later if the need arises though. 2 options for this, which probably nobody ever uses, is a bit overkill imo
