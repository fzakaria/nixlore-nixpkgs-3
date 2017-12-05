From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: allow extra cli options for daemon
Date: Tue, 05 Dec 2017 15:24:02 +0000
Message-ID: <32327.rc154978754@nixpkgs.nixlore.dev>
In-Reply-To: <32327.rc154859519@nixpkgs.nixlore.dev>
References: <32327@nixpkgs.nixlore.dev> <32327.rc154859519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32327#discussion_r154978754
X-GitHub-Login: kevin-hanselman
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

I looked at several examples of an `extraOptions`... option, and there seems to be a roughly 50/50 split between a single string and lists of strings. Is there a strong reason for me to change this? Do core maintainers prefer one over the other?
