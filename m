From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Fri, 29 Sep 2017 13:43:08 +0000
Message-ID: <29865.rc141871258@nixpkgs.nixlore.dev>
In-Reply-To: <29865.rc141737186@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.rc141737186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r141871258
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.traefik = {
> +      description = "Traefik web server";
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = ''${cfg.package.bin}/bin/traefik -l debug --configfile=${configFile}'';

Ah sorry, I forgot to remove that. I had it there while debugging.
