From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Fri, 16 Mar 2018 03:53:58 +0000
Message-ID: <36864.rc174992451@nixpkgs.nixlore.dev>
In-Reply-To: <36864.rc174907846@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev> <36864.rc174907846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#discussion_r174992451
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -75,9 +68,12 @@ with lib;
> [...]
> -        default = 600;
> -        type = int;
> -        description = "The interval at which to run the check and update.";
> +        default = "10min";
> +        type = str;
> +        description = ''
> +          The interval at which to run the check and update.
> +          See <command>man 7 systemd.time</command> for the format.

Nice, thanks!
