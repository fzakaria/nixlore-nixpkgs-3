From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata version bump and module permission fix
Date: Thu, 19 Oct 2017 23:32:59 +0000
Message-ID: <30550.rc145849358@nixpkgs.nixlore.dev>
In-Reply-To: <30550.rc145829051@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev> <30550.rc145829051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550#discussion_r145849358
X-GitHub-Login: cransom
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

Oh, no reason. I didn't realize this got flipped. I'll switch it back.
