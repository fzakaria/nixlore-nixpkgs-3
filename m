From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Mon, 29 Jul 2019 10:25:49 +0000
Message-ID: <62771.rc308158545@nixpkgs.nixlore.dev>
In-Reply-To: <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308158545
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -136,67 +144,73 @@ in {
> [...]
> +          ""
> +          "${pkgs.mpd}/bin/mpd --no-daemon ${mpdConf}"
> +        ];
>        };
>      };
>  
> -    users.users = optionalAttrs (cfg.user == name) (singleton {
> +    users.users = lib.mkIf cfg.startSystemWide (optionalAttrs (cfg.user == name) (singleton {

`users.users = lib.mkIf cfg.startSystemWide (optionalAttrs (cfg.user == name)` -> `users.users = optionalAttrs (cfg.user == name && cfg.startSystemWide)`
