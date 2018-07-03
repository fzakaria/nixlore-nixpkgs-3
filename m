From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.synergy: Use graphical target (fixes #9468)
Date: Tue, 03 Jul 2018 14:31:30 +0000
Message-ID: <40747.rc199829294@nixpkgs.nixlore.dev>
In-Reply-To: <40747.patch.9a63f51454e5@nixpkgs.nixlore.dev>
References: <40747@nixpkgs.nixlore.dev> <40747.patch.9a63f51454e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40747#discussion_r199829294
X-GitHub-Login: infinisil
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

Does the server really need X11 for it to work?

Also, these services run in the user systemd session with this change, can this change behaviour? Is this intended like this?
