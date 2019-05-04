From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Sat, 04 May 2019 10:17:28 +0000
Message-ID: <60151.rc280976745@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r280976745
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

I use a command to generate the database on startup

```
      serviceConfig = {    
        DynamicUser = true;    
        StateDirectory = "mautrix-telegram";    
        preStart = ''    
          ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config=${configFile}/config.yaml upgrade head    
        '';    
        ExecStart = ''    
          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"    
        '';    
        Restart = "on-failure";    
      };

```
