From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Mon, 13 Aug 2018 17:22:17 +0000
Message-ID: <44923.rc209691282@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209691282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
>      systemd.services.thermald = {
>        description = "Thermal Daemon Service";
>        wantedBy = [ "multi-user.target" ];
> -      script = "exec ${pkgs.thermald}/sbin/thermald --no-daemon --dbus-enable";
> +      script = ''
> +        exec ${pkgs.thermald}/sbin/thermald \
> +          --no-daemon \
> +          ${optionalString cfg.debug "--loglevel=debug"} \

This can be put into `serviceConfig.ExecStart` directly, without the `exec`
