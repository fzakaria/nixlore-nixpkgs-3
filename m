From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Mon, 05 Aug 2019 04:58:18 +0000
Message-ID: <56255.rc310438478@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc310406308@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc310406308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r310438478
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -45,7 +45,7 @@ let
>    ''));
>  
>    configFile = pkgs.writers.writeNginxConfig "nginx.conf" ''
> -    user ${cfg.user} ${cfg.group};
> +    pid /run/nginx/nginx.pid;

Need to correct work logrotate:
```
      {
        create 0640 web-nginx ${cfgGr-01}
        postrotate
          [ ! -f /run/nginx/nginx.pid ] || kill -USR1 `cat /run/nginx/nginx.pid`
        endscript
      }
```
