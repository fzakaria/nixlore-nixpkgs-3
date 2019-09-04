From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 04 Sep 2019 16:32:01 +0000
Message-ID: <56255.rc320857484@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320370720@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320370720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320857484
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

I start nginx with the example config:
`nginx -c /nginx.conf`
```
nginx: [alert] could not open error log file: open() "/nix/store/vz4ryj7my3yzl2xmdvvxax8f97fn8inb-nginx-1.14.0/logs/error.log" failed (30: Read-only file system)
2019/09/04 19:22:25 [emerg] 9461#9461: mkdir() "/nix/store/vz4ryj7my3yzl2xmdvvxax8f97fn8inb-nginx-1.14.0/client_body_temp" failed (30: Read-only file system)
```
Without `-p /var/spool/nginx` switch nginx is trying to write files to a read-only directory /nix/store/4xrqhh1s4xmbnin2d7pkf73hdy1zj9vf-nginx-1.16.1 and fails
```
nginx version: nginx/1.16.1
Usage: nginx [-?hvVtTq] [-s signal] [-c filename] [-p prefix] [-g directives]

Options:
  -?,-h         : this help
  -v            : show version and exit
  -V            : show version and configure options then exit
  -t            : test configuration and exit
  -T            : test configuration, dump it and exit
  -q            : suppress non-error messages during configuration testing
  -s signal     : send signal to a master process: stop, quit, reopen, reload
  -p prefix     : set prefix path (default: /nix/store/4xrqhh1s4xmbnin2d7pkf73hdy1zj9vf-nginx-1.16.1/)
  -c filename   : set configuration file (default: conf/nginx.conf)
  -g directives : set global directives out of configuration file
```
