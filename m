From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 09:58:42 +0000
Message-ID: <72065.rc339981855@nixpkgs.nixlore.dev>
In-Reply-To: <72065.rc339924036@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.rc339924036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339981855
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -4,42 +4,41 @@ with lib;
> [...]
> +      description = "software fan control";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "lm_sensors.service" ];
> +
>        serviceConfig = {
> -        Type = "simple";
> -        ExecStart = "${pkgs.lm_sensors}/bin/fancontrol ${configFile}";
> +        PIDFile = "/run/fancontrol.pid";

If you have look at the top of the `fancontrol` script it states `/var/run/fancontrol`. I am also not sure I understand the purpose of using the PID file option here. The service does not fork(?) In that case `Type = "simple"` would be the right choice. The `PIDFile` option should then not be necessary.
