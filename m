From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 29 Jun 2019 17:41:09 +0000
Message-ID: <62864.rc298806446@nixpkgs.nixlore.dev>
In-Reply-To: <62864.rc298804897@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev> <62864.rc298804897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#discussion_r298806446
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +  };
> +
> +  config = let
> +    cfg = config.services.matrix-appservice-irc;
> +    configFile = pkgs.writeText "matrix-appservice-irc-config.json" (builtins.toJSON cfg.config);
> +    registrationFile = pkgs.runCommand "matrix-appservice-irc-registration.yaml" { preferLocalBuild = true; } ''
> +      ${pkgs.matrix-appservice-irc}/bin/matrix-appservice-irc \

Amended.
