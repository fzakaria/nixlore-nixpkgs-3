From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Thu, 28 Dec 2017 00:56:10 +0000
Message-ID: <33116.c354206645@nixpkgs.nixlore.dev>
In-Reply-To: <33116@nixpkgs.nixlore.dev>
References: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116#issuecomment-354206645
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `journalctl -eu nginx`

```
Dec 27 17:45:53 crow systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Dec 27 17:45:53 crow systemd[1]: Stopping Nginx Web Server...
Dec 27 17:46:07 crow systemd[1]: Reloading Nginx Web Server.
Dec 27 17:46:07 crow systemd[1]: Reloaded Nginx Web Server.
```

followed by a bunch of 404 errors

# `systemctl status nginx`
```
$ systemctl status nginx
● nginx.service - Nginx Web Server
   Loaded: loaded (/nix/store/gp8m84sgiansm86h9n6105dh597gj92a-unit-nginx.service/nginx.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2017-12-27 17:45:53 EST; 2h 8min ago
  Process: 18551 ExecReload=/nix/store/r90xqqmd36fv3s53bf92s3vxhdnbwfn7-coreutils-8.28/bin/kill -HUP $MAINPID (code=exited, status=0/SUCCESS)
  Process: 18277 ExecStartPre=/nix/store/sg1qpd12hih1szi5l2xvq5mvxngswsq4-unit-script/bin/nginx-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 18282 (nginx)
    Tasks: 2 (limit: 4915)
   CGroup: /system.slice/nginx.service
           ├─18282 nginx: master process /nix/store/hzfvxq1g1awvzabhhzlmbgsyfxarf9f8-nginx-1.12.1/bin/nginx -c /nix/store/6mvj4mlb8ldpa33wdp2i13fq6a81r3d8-nginx.conf -p /var/spool/nginx
           └─18552 nginx: worker process

Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *43 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/frameworks_to_remove.png" failed (2: No such file or directory),
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *45 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/disable_pch.png" failed (2: No such file or directory), client:
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *47 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/expand_targets_drawer.png" failed (2: No such file or directory)
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *48 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/remove_test_target.png" failed (2: No such file or directory), c
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *46 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/add_framework.png" failed (2: No such file or directory), client
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *44 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/copy_resources.png" failed (2: No such file or directory), clien
Dec 27 18:55:44 crow nginx[18282]: 2017/12/27 18:55:44 [error] 18552#18552: *43 open() "/srv/www/writing/sdl-2-on-os-x-mavericks/success.png" failed (2: No such file or directory), client: 80.1
Dec 27 18:55:47 crow nginx[18282]: 2017/12/27 18:55:47 [error] 18552#18552: *45 open() "/srv/www/favicon.ico" failed (2: No such file or directory), client: 80.161.174.246, server: joseph-long.
Dec 27 19:04:12 crow nginx[18282]: 2017/12/27 19:04:12 [error] 18552#18552: *50 open() "/srv/www/robots.txt" failed (2: No such file or directory), client: 194.187.170.145, server: joseph-long.
Dec 27 19:50:44 crow nginx[18282]: 2017/12/27 19:50:44 [error] 18552#18552: *62 open() "/srv/www/favicon.ico" failed (2: No such file or directory), client: 113.40.255.2, server: joseph-long.co
```
