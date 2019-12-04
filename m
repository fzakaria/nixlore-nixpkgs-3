From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Wed, 04 Dec 2019 19:40:52 +0000
Message-ID: <72060.rc353944129@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340298721@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340298721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r353944129
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +    config = mkIf cfg.enable {
> +      systemd.services.sanoid = {
> +        description = "Sanoid snapshot service";
> +        serviceConfig.ExecStart = "${pkgs.sanoid}/bin/sanoid --cron --configdir=${configDir} ${cfg.extraArgs}";
> +        after = [ "zfs.target" ];
> +        startAt = cfg.interval;
> +      };

[AFAICT the prefixes can be used](https://github.com/aanderse/nixpkgs/blob/1af592d65fb3f73c536c520e990314e1ad096258/nixos/modules/services/security/munge.nix#L53), just not with pretty abstractions like `script`/`preStart`/`preStop`/etc.
