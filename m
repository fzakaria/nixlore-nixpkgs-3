From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Wed, 04 Oct 2017 10:51:40 +0000
Message-ID: <29865.rc142638571@nixpkgs.nixlore.dev>
In-Reply-To: <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142638571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -82,7 +78,12 @@ in {
> [...]
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
> +        PermissionsStartOnly = true;
>          ExecStart = ''${cfg.package.bin}/bin/traefik --configfile=${configFile}'';
> +        ExecStartPre = [
> +          ''${pkgs.coreutils}/bin/mkdir -p "${cfg.dataDir}"''
> +          ''${pkgs.coreutils}/bin/install -d -m700 --owner traefik --group traefik "${cfg.dataDir}"''
> +        ];

I added this to make acme work by default.
