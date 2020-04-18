From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Sat, 18 Apr 2020 23:37:22 +0000
Message-ID: <83166.rc410771892@nixpkgs.nixlore.dev>
In-Reply-To: <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev> <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#discussion_r410771892
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -490,6 +502,8 @@ in
>          restartTriggers = [ nixConf ];
>        };
>  
> +    systemd.tmpfiles.rules = [ "d ${cfg.buildLocation} 0775 root root -" ];

This breaks write permissions for non-root on `/tmp` with the default value and `boot.tmpOnTmpfs = true;`
```
setting up tmpfiles
[/etc/tmpfiles.d/tmp.conf:11] Duplicate line for path "/tmp", ignoring.
```
```
$ getfacl /tmp
getfacl: Removing leading '/' from absolute path names
# file: tmp/
# owner: root
# group: root
user::rwx
group::rwx
other::r-x
```
