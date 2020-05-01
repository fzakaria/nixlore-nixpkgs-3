From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Fri, 01 May 2020 20:17:44 +0000
Message-ID: <86494.c622549059@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-622549059
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- TEST service.zeek setting
```
  services.zeek = {
    enable = true;
    standalone = true;
    interface = "eno1";
    listenAddress = "localhost";
    privateScript = ''
    @load /home/gtrun/project/hardenedlinux-zeek-script/scripts/zeek-query.zeek
    '';
  };
```
-  TEST systemctl --user status zeek.service  (https://github.com/hardenedlinux/debian-nix-manager/blob/master/modules/zeek.nix) for home-manager. 
```
● zeek.service
   Loaded: loaded (/nix/store/w4sr0hzjsnj38sd3x3znm2i9043w1yxx-zeek.service/zeek.service; linked; vendor preset: enabled)
   Active: active (running) since Sat 2020-05-02 00:00:29 EDT; 1min 10s ago
  Process: 12297 ExecStartPre=/nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /nix/store/bibwqxc59ggqsl06lplng7wcfswgyv
 Main PID: 12320 (bash)
   CGroup: /user.slice/user-1000.slice/user@1000.service/zeek.service
           ├─12320 /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /nix/store/zrnjfvn6hs93ri346n5s6zwndbs8chnn-zeek-one
           ├─12384 /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /var/lib/zeek/scripts/run-zeek -1 -i enp0s3 -U .stat
           ├─12390 /nix/store/vh1f9s48sjaw0i0fy1d5bq01ggb5j1l1-zeek-3.0.5/bin/zeek -i enp0s3 -U .status -p zeekctl -p zeekctl-live -p sta
           └─12418 sleep infinity
lines 1-10/10 (END)
```
PATH env_vars check
```
==== .cmdline
-i enp0s3 -U .status -p zeekctl -p zeekctl-live -p standalone -p local -p zeek local.zeek zeekctl zeekctl/standalone zeekctl/auto

==== .env_vars
PATH=/nix/store/vh1f9s48sjaw0i0fy1d5bq01ggb5j1l1-zeek-3.0.5/bin:/var/lib/zeek/scripts:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/home/test/.nix-profile/bin/
ZEEKPATH=/var/lib/zeek/spool/installed-scripts-do-not-touch/site::/var/lib/zeek/spool/installed-scripts-do-not-touch/auto:/nix/store/vh1f9s48sjaw0i0fy1d5bq01ggb5j1l1-zeek-3.0.5/share/zeek:/nix/store/vh1f9s48sjaw0i0fy1d5bq01ggb5j1l1-zeek-3.0.5/share/zeek/policy:/nix/store/vh1f9s48sjaw0i0fy1d5bq01ggb5j1l1-zeek-3.0.5/share/zeek/site
CLUSTER_NODE=

==== .status
RUNNING [net_run]
```
-  sudo systemctl status zeek.service
