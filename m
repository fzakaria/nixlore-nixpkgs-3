From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Fri, 24 Aug 2018 22:35:56 +0000
Message-ID: <45306.rc212770064@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211319733@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211319733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r212770064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -35,23 +85,98 @@ in
> [...]
> +        description = ''
> +          Whether to fetch location from NMEA sources on local network.
> +        '';
> +      };
> +
> +      extraWhitelistedAgents = mkOption {
> +        type = types.listOf types.str;
> +        default =  [ "" ];

I agree, I think this will result in the `whitelist` field always containing an empty string due to the merge strategy.
