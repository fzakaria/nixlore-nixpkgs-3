From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Thu, 28 Sep 2017 21:09:52 +0000
Message-ID: <29865.rc141737186@nixpkgs.nixlore.dev>
In-Reply-To: <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r141737186
X-GitHub-Login: Mic92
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

Is debug a good default for logging?
