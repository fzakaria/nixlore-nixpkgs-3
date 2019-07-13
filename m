From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sat, 13 Jul 2019 15:19:05 +0000
Message-ID: <60436.rc303208828@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303208828
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +          Group = cfg.group;
> +          ExecStartPre = "-${exe} ${cfg.dataDir} --init server";
> +          ExecStart = "${exe} ${cfg.dataDir} --listen ${listenParams}";
> +          };
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = mkIf (cfg.user == "tiddlywiki") [

I've made another clean test. Cannot create `b` when `a` is absent even using `switch`

    systemd.tmpfiles.rules = [
      "d '/home/nazarii/a/b' 0750 nazarii users - -"
    ];

```
sudo nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/4fi9ls234ny7bkgb9735dlsh7iryn53y-etc-nixos.conf.drv
  /nix/store/2g3wdxxql1a33r8zjhsh1f2k3g7b0dkd-etc.drv
  /nix/store/vsvyzrv7ki66pk0ybgi11i18c4hyrb40-nixos-system-bardiuk-19.09pre184759.88c2586958f.drv
building '/nix/store/4fi9ls234ny7bkgb9735dlsh7iryn53y-etc-nixos.conf.drv'...
building '/nix/store/2g3wdxxql1a33r8zjhsh1f2k3g7b0dkd-etc.drv'...
building '/nix/store/vsvyzrv7ki66pk0ybgi11i18c4hyrb40-nixos-system-bardiuk-19.09pre184759.88c2586958f.drv'...
activating the configuration...
setting up /etc...
reloading user units for nazarii...
setting up tmpfiles
Detected unsafe path transition /home/nazarii → /home/nazarii/a during canonicalization of /home/nazarii/a.
warning: error(s) occurred while switching to the new configuration
```

```
ls -la ~/a
total 8
drwxr-xr-x  2 root    root  4096 Jul 13 16:14 .
drwx------ 48 nazarii users 4096 Jul 13 16:14 ..
```
