From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 21:57:03 +0000
Message-ID: <5832.c70428184@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70428184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, after the server reboot:

```
[root@www:~]# systemctl status nginx.service
● nginx.service - Nginx Web Server
   Loaded: loaded (/nix/store/1g3dbqzryg1l2fzqnblabb9imkk838k0-unit-nginx.service/nginx.service)
   Active: failed (Result: exit-code) since Sun 2015-01-18 22:46:45 CET; 38s ago
  Process: 1296 ExecStart=/nix/store/3d84smddcfa8k3kr73sagvqap8w8vz1p-nginx-1.6.2/bin/nginx -c /nix/store/50yx9bqzivmjkm20aspxfw22y6cc5kwa-nginx.conf -p /var/spool/nginx (code=exited, status=1/FAILURE)
  Process: 1281 ExecStartPre=/nix/store/pdfqw0qjr19fvbzfpxwyjhdlaiafxcy5-unit-script/bin/nginx-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1296 (code=exited, status=1/FAILURE)

Jan 18 22:46:45 www systemd[1]: Started Nginx Web Server.
Jan 18 22:46:45 www nginx[1296]: nginx: [emerg] bind() to ##.##.###.###:80 failed (99: Cannot assign requested address)
Jan 18 22:46:45 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 18 22:46:45 www systemd[1]: Unit nginx.service entered failed state.
Jan 18 22:46:45 www systemd[1]: nginx.service failed.

[root@www:~]# journalctl -b |grep -v 'rejected connection' |less
...
Jan 18 22:46:45 www systemd[1]: Started Networking Setup.
Jan 18 22:46:45 www systemd[1]: Starting Extra networking commands....
Jan 18 22:46:45 www dhcpcd[1261]: eth0: soliciting an IPv6 router
Jan 18 22:46:45 www systemd[1]: Started Extra networking commands..
Jan 18 22:46:45 www systemd[1]: Starting Network.
Jan 18 22:46:45 www systemd[1]: Reached target Network.
Jan 18 22:46:45 www systemd[1]: Starting Postfix mail server...
Jan 18 22:46:45 www systemd[1]: Starting Execute /etc/rc.local...
Jan 18 22:46:45 www systemd[1]: Starting Nginx Web Server...
Jan 18 22:46:45 www systemd[1]: Started Execute /etc/rc.local.
Jan 18 22:46:45 www kernel: io scheduler deadline registered
Jan 18 22:46:45 www systemd[1]: Started Nginx Web Server.
Jan 18 22:46:45 www nginx[1296]: nginx: [emerg] bind() to ##.##.###.###:80 failed (99: Cannot assign requested address)
Jan 18 22:46:45 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 18 22:46:45 www systemd[1]: Unit nginx.service entered failed state.
Jan 18 22:46:45 www systemd[1]: nginx.service failed.
...
```

Apparantly it didn't start after server reboot, so I started it manually.

```
[root@www:~]# systemctl start nginx.service

[root@www:~]# systemctl status nginx.service
● nginx.service - Nginx Web Server
   Loaded: loaded (/nix/store/1g3dbqzryg1l2fzqnblabb9imkk838k0-unit-nginx.service/nginx.service)
   Active: active (running) since Sun 2015-01-18 22:47:29 CET; 3s ago
  Process: 1492 ExecStartPre=/nix/store/pdfqw0qjr19fvbzfpxwyjhdlaiafxcy5-unit-script/bin/nginx-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1496 (nginx)
   CGroup: /system.slice/nginx.service
           ├─1496 nginx: master process /nix/store/3d84smddcfa8k3kr73sagvqap8w8vz1p-nginx-1.6.2/bin/nginx -c /nix/store/50yx9bqzivmjkm20aspxfw22y6cc5kwa-nginx.conf -p /var/spool/nginx
           └─1499 nginx: worker process

Jan 18 22:47:29 www systemd[1]: Starting Nginx Web Server...
Jan 18 22:47:29 www systemd[1]: Started Nginx Web Server.
```
