From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix gitweb submodule
Date: Sat, 07 Apr 2018 05:49:26 +0000
Message-ID: <38527.rc179909339@nixpkgs.nixlore.dev>
In-Reply-To: <38527.rc179909158@nixpkgs.nixlore.dev>
References: <38527@nixpkgs.nixlore.dev> <38527.rc179909158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38527#discussion_r179909339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -22,36 +22,31 @@ in
> [...]
> +          tryFiles = "$uri @gitweb";
> +        };
> +        locations."@gitweb" = {
>            extraConfig = ''
>              include ${pkgs.nginx}/conf/fastcgi_params;
>              fastcgi_param GITWEB_CONFIG ${cfg.gitwebConfigFile};
> -            fastcgi_pass unix:/run/gitweb.sock;
> +            fastcgi_pass unix:/run/gitweb/gitweb.sock;

@wmertens Before this PR systemd does socket magic, after this PR gitweb does it itself (I didn't know its able to do that - its not part of gitweb docs but part of `CGI::Fast` library docs which gitweb uses for fastcgi mode).
Socket is still owned by nginx, since gitweb is run under nginx user. And with `RuntimeDirectory` systemd creates `/run/gitweb` folder with nginx owner, so gitweb is allowed to write socket there.
