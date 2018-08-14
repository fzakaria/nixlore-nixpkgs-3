From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 08:08:35 +0000
Message-ID: <44923.rc209861818@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209673844@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209673844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209861818
X-GitHub-Login: jakefwoods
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

I _think_ this might be related to the index of the acpi device and so I'm not sure if we should infer it this way. 

In particular I'm thinking of it from the perspective of someone copying a config from the internet, I'd imagine they'd expect an `index` parameter and would be surprised to find it missing, so I feel like it might be worth keeping even though we _might_ be able to infer it.

What do you think?
