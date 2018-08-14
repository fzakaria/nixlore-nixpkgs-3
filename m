From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 20:14:24 +0000
Message-ID: <44923.rc210088315@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209673844@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209673844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r210088315
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +  };
> +
> +  tripPointCoolingDeviceConfig = with types; submodule {
> +    options = {
> +      Index = mkOption {
> +        type = nullOr int;
> +        default = null;
> +        description = "The index of this cooling device";

Hmm yeah, I'd still prefer not having unnecessary options, uniformity over NixOS options seems more important than keeping the original config file options.

Would be good to have more information on whether this index server another purpose than just telling the index in the list.
