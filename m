From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 06 Dec 2019 19:51:05 +0000
Message-ID: <72060.rc355003462@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340298721@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340298721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r355003462
X-GitHub-Login: lopsided98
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

See: https://github.com/jimsalterjrs/sanoid/pull/463
