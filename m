From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 29 Jun 2019 17:47:29 +0000
Message-ID: <62864.rc298806600@nixpkgs.nixlore.dev>
In-Reply-To: <62864.patch.6e74d80d800d@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev> <62864.patch.6e74d80d800d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#discussion_r298806600
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,123 @@
> [...]
> +        default = "ircbot";
> +        description = ''
> +          The user ID localpart to assign to the application service bot.
> +        '';
> +      };
> +
> +      homeserverService = mkOption {
> +        type = types.nullOr types.string;

Forgot that one. Should be `str`.
