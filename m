From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 23:02:20 +0000
Message-ID: <62744.rc291777494@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291762198@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291762198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291777494
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +            --file='${registrationYAML}' \
> +            --config='${configYAML}' \
> +            --port='${toString cfg.port}'
> +        '';
> +        Restart = "always";
> +        DynamicUser = true;
> +        StateDirectory = baseNameOf dataDir;
> +        EnvironmentFile = cfg.environmentFile;

I guess a simple `if [ ! -f "$file" ];` should be sufficient. This is just to ensure that a string path outside of the Nix store <del>doesn't</del> does exist.
