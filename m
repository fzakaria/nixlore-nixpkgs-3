From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix gitweb submodule
Date: Sat, 07 Apr 2018 05:38:14 +0000
Message-ID: <38527.rc179909158@nixpkgs.nixlore.dev>
In-Reply-To: <38527.patch.073089914e78@nixpkgs.nixlore.dev>
References: <38527@nixpkgs.nixlore.dev> <38527.patch.073089914e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38527#discussion_r179909158
X-GitHub-Login: wmertens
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

I don't really understand this change, so gitweb was trying to create its own socket?
Also, the previous socket was owned by nginx, and this one?
