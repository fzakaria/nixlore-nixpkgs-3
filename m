From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: allow extra cli options for daemon
Date: Thu, 07 Dec 2017 08:36:45 +0000
Message-ID: <32327.rc155457367@nixpkgs.nixlore.dev>
In-Reply-To: <32327.patch.0dfcd45001a2@nixpkgs.nixlore.dev>
References: <32327@nixpkgs.nixlore.dev> <32327.patch.0dfcd45001a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32327#discussion_r155457367
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -222,7 +234,7 @@ in
>  
>        path = [ pkgs.nettools ]; # for hostname and dnsdomanname calls in smartd
>  
> -      serviceConfig.ExecStart = "${pkgs.smartmontools}/sbin/smartd --no-fork --configfile=${smartdConf}";
> +      serviceConfig.ExecStart = "${pkgs.smartmontools}/sbin/smartd ${cfg.extraOptions} --no-fork --configfile=${smartdConf}";

Assuming the attribute is converted to a list of strings, we will need ```lib.concatStringsSep " " cfg.extraOptions``` here.
