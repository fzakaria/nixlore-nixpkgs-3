From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 07:35:11 +0000
Message-ID: <72065.rc339924223@nixpkgs.nixlore.dev>
In-Reply-To: <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339924223
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -4,42 +4,41 @@ with lib;
> [...]
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "lm_sensors.service" ];
> +
>        serviceConfig = {
> -        Type = "simple";
> -        ExecStart = "${pkgs.lm_sensors}/bin/fancontrol ${configFile}";
> +        PIDFile = "/run/fancontrol.pid";
> +        ExecStart = "${pkgs.lm_sensors}/sbin/fancontrol ${configFile}";

```suggestion
        ExecStart = "${pkgs.lm_sensors}/bin/fancontrol ${configFile}";
```
nix generates a link for `sbin` but everything is `bin`.
