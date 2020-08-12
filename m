From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nginx: don't hide nginx config errors on nixos-rebuild --switch with reload enabled
Date: Wed, 12 Aug 2020 10:05:13 +0000
Message-ID: <76179.rc469149970@nixpkgs.nixlore.dev>
In-Reply-To: <76179.patch.6ddee58f115c@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev> <76179.patch.6ddee58f115c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179#discussion_r469149970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -706,11 +708,18 @@ in
> [...]
> +      serviceConfig.TimeoutSec = 60;
>        script = ''
>          if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
> -          ${pkgs.systemd}/bin/systemctl reload nginx.service
> +          ${execCommand} -t && \
> +            ${pkgs.systemd}/bin/systemctl reload nginx.service
>          fi
>        '';

This line breaks nginx. It causes directories in `/var/cache/nginx/` to be owned by `nobody`, which breaks large POST uploads. I think this might due the fact that nginx is no longer started as root. cc @Izorkin
