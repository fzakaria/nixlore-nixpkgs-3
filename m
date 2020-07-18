From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Sat, 18 Jul 2020 07:14:06 +0000
Message-ID: <82429.rc456760006@nixpkgs.nixlore.dev>
In-Reply-To: <82429.rc391855717@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.rc391855717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r456760006
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -257,12 +270,12 @@ in {
> [...]
> -      description = "MediaTomb media Server";
> +    systemd.services."${name}"= {
> +      description = "${cfg.serverName} media Server";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.mediatomb ];
> -      serviceConfig.ExecStart = "${pkgs.mediatomb}/bin/mediatomb -p ${toString cfg.port} ${if cfg.interface!="" then "-e ${cfg.interface}" else ""} ${if cfg.customCfg then "" else "-c ${mtConf}"} -m ${cfg.dataDir}";
> +      path = [ pkg ];

I gather it's not since the command line specifies the full path to the binary...
We'll see ;)
