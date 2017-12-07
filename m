From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: allow extra cli options for daemon
Date: Thu, 07 Dec 2017 08:31:16 +0000
Message-ID: <32327.rc155456370@nixpkgs.nixlore.dev>
In-Reply-To: <32327.rc154859519@nixpkgs.nixlore.dev>
References: <32327@nixpkgs.nixlore.dev> <32327.rc154859519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32327#discussion_r155456370
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -108,6 +108,18 @@ in
>          '';
>        };
>  
> +      extraOptions = mkOption {
> +        default = "";
> +        type = types.str;

I'm with @bjornfor on this for the same reason.
