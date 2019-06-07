From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 07 Jun 2019 09:46:08 +0000
Message-ID: <60151.rc291523679@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r291523679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "matrix-synapse.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mautrix-telegram";
> +        ExecStart = ''
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"

Sorry, I've just seen the last answer while reading unread GitHub notifications. In fact that's even better than my solution :+1:
