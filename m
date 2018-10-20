From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Sat, 20 Oct 2018 19:39:37 +0000
Message-ID: <48728.rc226837691@nixpkgs.nixlore.dev>
In-Reply-To: <48728.patch.c0d90b57d68e@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.patch.c0d90b57d68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r226837691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
> @@ -0,0 +1,96 @@
> [...]
> +        type = types.int;
> +        description = ''
> +          The verbosity level (0-9).
> +        '';
> +      };
> +
> +      silence = mkOption {
> +        default = 0;

as this is a true/false toggle this should be of type boolean and then transformed with `if cfg.silent then "1" else "0"`.
