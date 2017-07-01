From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heartbeat service: init
Date: Sat, 01 Jul 2017 18:38:02 +0000
Message-ID: <27019.rc125166863@nixpkgs.nixlore.dev>
In-Reply-To: <27019.patch.97e8422541d2@nixpkgs.nixlore.dev>
References: <27019@nixpkgs.nixlore.dev> <27019.patch.97e8422541d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27019#discussion_r125166863
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "heartbeat log shipper";
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p ${cfg.stateDir}/data
> +        mkdir -p ${cfg.stateDir}/logs
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${pkgs.heartbeat}/bin/heartbeat -c ${heartbeatYml} -path.data ${cfg.stateDir}/data -path.logs ${cfg.stateDir}/logs";

Quote your variables.
