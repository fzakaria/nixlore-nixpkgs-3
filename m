From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 16:34:41 +0000
Message-ID: <45306.rc211328017@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211319733@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211319733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211328017
X-GitHub-Login: infinisil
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

`[]` and `[ "" ]` are both lists of strings, but I don't see a reason to include `""` by default
