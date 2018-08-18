From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Sat, 18 Aug 2018 14:22:03 +0000
Message-ID: <44923.rc211077248@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r211077248
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -6,25 +6,50 @@ let
> [...]
>        wantedBy = [ "multi-user.target" ];
> -      script = "exec ${pkgs.thermald}/sbin/thermald --no-daemon --dbus-enable";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.thermald}/sbin/thermald \
> +            --no-daemon \
> +            ${optionalString cfg.debug "--loglevel=debug"} \
> +            ${optionalString (cfg.configFile != null) "--config-file ${config.environment.etc."thermald/thermal-conf.xml".source.outPath}"} \

With the above mentioned change, this would also become an easier `--config-file ${cfg.configFile}`
