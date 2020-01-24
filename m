From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: resync with upstream unit file
Date: Fri, 24 Jan 2020 17:08:34 +0000
Message-ID: <78360.rc370743417@nixpkgs.nixlore.dev>
In-Reply-To: <78360.rc370116890@nixpkgs.nixlore.dev>
References: <78360@nixpkgs.nixlore.dev> <78360.rc370116890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78360#discussion_r370743417
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -64,32 +64,38 @@ in {
> [...]
>          Type = "simple";
>          User = "caddy";
>          Group = "caddy";
> -        Restart = "on-failure";
> -        StartLimitInterval = 86400;
> -        StartLimitBurst = 5;
> +        Restart = "on-abnormal";
> +        StartLimitIntervalSec = 14400;

It won't help our SSL issue, but it's still useful to get the defaults from upstream.
