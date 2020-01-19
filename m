From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 16:14:43 +0000
Message-ID: <77578.rc368305187@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r368305187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -111,6 +96,31 @@ let
> [...]
> +        description = "DNS Challenge provider";
> +      };
> +
> +      credentialsFile = mkOption {
> +        type = types.str;
> +        description = ''
> +          File containing DNS provider credentials passed as environment variables.
> +          See https://go-acme.github.io/lego/dns/ for more information.

Maybe make the format clearer by mentioning that this is passed into the EnvironmentFile option of the systemd unit. 

Also specify that we should look up the required keys for the seleted provider from the lego docs, not just "information".
