From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata version bump and module permission fix
Date: Thu, 19 Oct 2017 21:28:13 +0000
Message-ID: <30550.rc145829051@nixpkgs.nixlore.dev>
In-Reply-To: <30550.patch.4db7845db163@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev> <30550.patch.4db7845db163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550#discussion_r145829051
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -31,9 +46,9 @@ in {
>        };
>  
>        configText = mkOption {
> -        type = types.lines;
> -        default = "";
> -        description = "netdata.conf configuration.";
> +        type = types.nullOr types.str;

any reason not to keep using `types.lines` here?
