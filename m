From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Sun, 31 May 2020 08:35:15 +0000
Message-ID: <87867.rc432923638@nixpkgs.nixlore.dev>
In-Reply-To: <87867.rc430483940@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev> <87867.rc430483940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#discussion_r432923638
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -158,11 +148,31 @@ in {
> [...]
>          User = cfg.user;
>          Group = cfg.group;
> -        # Runtime directory and mode
> -        RuntimeDirectory = "netdata";
> -        RuntimeDirectoryMode = "0755";
>          # Performance
>          LimitNOFILE = "30000";
> +        # Runtime directory and mode

Need to fix something?
