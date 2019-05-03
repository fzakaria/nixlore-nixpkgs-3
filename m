From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 03 May 2019 22:34:46 +0000
Message-ID: <60151.rc280948006@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r280948006
X-GitHub-Login: Vskilet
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

@Ma27 Is it possible that even if I merge your commit in #59519, I continue to have this errors on generation of files ?
