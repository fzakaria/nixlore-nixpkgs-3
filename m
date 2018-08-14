From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 04:54:37 +0000
Message-ID: <44923.rc209828482@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209682956@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209682956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209828482
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +        '';
> +      };
> +
> +      SamplingPeriod = mkOption {
> +        type = nullOr int;
> +        default = null;
> +        description = ''
> +          Delay in using this cdev, this takes some time to actually cool a zone

I believe it's seconds but I'm not 100% sure. I'll find out and update the description \:)
