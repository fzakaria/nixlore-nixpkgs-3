From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nginx: don't hide nginx config errors on nixos-rebuild --switch with reload enabled
Date: Mon, 23 Dec 2019 04:49:02 +0000
Message-ID: <76179.rc360765453@nixpkgs.nixlore.dev>
In-Reply-To: <76179.patch.6ddee58f115c@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev> <76179.patch.6ddee58f115c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179#discussion_r360765453
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -705,11 +707,15 @@ in
> [...]
> +      wantedBy = [ "multi-user.target" ];
>        restartTriggers = [ configFile ];
> +      stopIfChanged = false;
> +      serviceConfig.Type = "oneshot";
>        script = ''
>          if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
> -          ${pkgs.systemd}/bin/systemctl reload nginx.service
> +          ${execCommand} -s reload && \

Is the reload command following this still necessary if this command already performs a reload?
