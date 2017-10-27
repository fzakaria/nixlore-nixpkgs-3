From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexpy: init at 1.4.25
Date: Fri, 27 Oct 2017 06:48:22 +0000
Message-ID: <30847.rc147333861@nixpkgs.nixlore.dev>
In-Reply-To: <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
References: <30847@nixpkgs.nixlore.dev> <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30847#discussion_r147333861
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plexpy.nix b/nixos/modules/services/misc/plexpy.nix
> @@ -0,0 +1,90 @@
> [...]
> +     '';
> +      serviceConfig = {
> +        Type = "forking";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        PermissionsStartOnly = "true";
> +        GuessMainPID = "false";
> +        ExecStart = "${cfg.package}/bin/plexpy --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port} --pidfile ${cfg.dataDir}/plexpy.pid --daemon --nolaunch";

Should probably not run as a daemon. It looks to me like plexpy supports running in the foreground.
Change this and set `Type = "simple";`.
