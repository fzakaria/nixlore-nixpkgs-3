From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 04 Sep 2019 16:42:30 +0000
Message-ID: <56255.rc320862077@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320370720@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320370720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320862077
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -632,22 +627,35 @@ in
>        }
>      ];
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.stateDir}/logs' 0750 ${cfg.user} ${cfg.group} - -"

With `-p /var/spool/nginx` switch nginx automatically creates subdirectories in the specified directory, or, if it does not have permissions, logs error
`ls -lah /var/spool/nginx` 
```
итого 32K
drwxr-x--- 8 nginx nginx 4,0K авг 13 11:49 .
drwxr-xr-x 6 root  root  4,0K авг 19 20:52 ..
drwx------ 2 nginx nginx 4,0K авг 13 11:49 client_body_temp
drwx------ 4 nginx nginx 4,0K авг 13 21:20 fastcgi_temp
drwxr-x--- 2 nginx nginx 4,0K сен  3 21:34 logs
drwx------ 2 nginx nginx 4,0K авг 13 11:49 proxy_temp
drwx------ 2 nginx nginx 4,0K авг 13 11:49 scgi_temp
drwx------ 2 nginx nginx 4,0K авг 13 11:49 uwsgi_temp
```
