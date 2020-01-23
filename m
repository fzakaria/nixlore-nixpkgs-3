From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: resync with upstream unit file
Date: Thu, 23 Jan 2020 13:31:08 +0000
Message-ID: <78360.rc370116890@nixpkgs.nixlore.dev>
In-Reply-To: <78360.patch.34b0167c56b3@nixpkgs.nixlore.dev>
References: <78360@nixpkgs.nixlore.dev> <78360.patch.34b0167c56b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78360#discussion_r370116890
X-GitHub-Login: mkaito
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

I have my doubts that this will help. If Caddy retries internally, how is sytemd supposed to do anything about it?
