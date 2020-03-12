From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 19:41:42 +0000
Message-ID: <82429.rc391850099@nixpkgs.nixlore.dev>
In-Reply-To: <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391850099
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -257,12 +270,12 @@ in {
> [...]
> +    systemd.services."${name}"= {
> +      description = "${cfg.serverName} media Server";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.mediatomb ];
> -      serviceConfig.ExecStart = "${pkgs.mediatomb}/bin/mediatomb -p ${toString cfg.port} ${if cfg.interface!="" then "-e ${cfg.interface}" else ""} ${if cfg.customCfg then "" else "-c ${mtConf}"} -m ${cfg.dataDir}";
> +      path = [ pkg ];
> +      serviceConfig.ExecStart = "${pkg}/bin/${name} -p ${toString cfg.port} ${if cfg.interface!="" then "-e ${cfg.interface}" else ""} ${if cfg.customCfg then "" else "-c ${mtConf}"} -m ${cfg.dataDir}";

`if then else ""` -> `optionalString` would be nice.
