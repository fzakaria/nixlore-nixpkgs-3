From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.synergy: Use graphical target (fixes #9468)
Date: Wed, 11 Jul 2018 14:18:11 +0000
Message-ID: <40747.rc201707085@nixpkgs.nixlore.dev>
In-Reply-To: <40747.rc199829294@nixpkgs.nixlore.dev>
References: <40747@nixpkgs.nixlore.dev> <40747.rc199829294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40747#discussion_r201707085
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -83,20 +83,20 @@ in
> [...]
>          serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergyc -f ${optionalString (cfgC.screenName != "") "-n ${cfgC.screenName}"} ${cfgC.serverAddress}'';
>          serviceConfig.Restart = "on-failure";
>        };
>      })
>      (mkIf cfgS.enable {
> -      systemd.services."synergy-server" = {
> -        after = [ "network.target" ];
> +      systemd.user.services."synergy-server" = {

I believe this is all necessary, per #9468
