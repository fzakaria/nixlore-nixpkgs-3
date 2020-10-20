From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Tue, 20 Oct 2020 21:05:50 +0000
Message-ID: <84324.rc508839134@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r508839134
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,149 @@
> [...]
> +        default = 256;
> +        description = ''
> +          Maximum size in Megabytes of cache used to store compile environments of compile clients.
> +        '';
> +      };
> +
> +      netName = mkOption {
> +        type = types.nullOr types.str;

What does this `null` represent? This isn't obvious from the option description. I suggest adding an explanation for each of the `null`able options.
