From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 21:01:30 +0000
Message-ID: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx service doesn't start on reboot as it can't bind.
once solution is found, it might be also applied to the dovecot service https://github.com/NixOS/nixpkgs/issues/5830

```
[root@www:~]# systemctl status nginx.service
● nginx.service - Nginx Web Server
   Loaded: loaded (/nix/store/hsmfgxipqhc5sx2zcxs89rb8yzdnjn5c-unit-nginx.service/nginx.service)
   Active: failed (Result: exit-code) since Sun 2015-01-18 02:36:12 CET; 1min 15s ago
  Process: 1305 ExecStart=/nix/store/3d84smddcfa8k3kr73sagvqap8w8vz1p-nginx-1.6.2/bin/nginx -c /nix/store/l0qz6acr98xg0w7k5prw8w8gwvxgzn0v-nginx.conf -p /var/spool/nginx (code=exited, status=1/FAILURE)
  Process: 1292 ExecStartPre=/nix/store/pdfqw0qjr19fvbzfpxwyjhdlaiafxcy5-unit-script/bin/nginx-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1305 (code=exited, status=1/FAILURE)

Jan 18 02:36:12 www systemd[1]: Started Nginx Web Server.
Jan 18 02:36:12 www nginx[1305]: nginx: [emerg] bind() to #ipv4-address#:80 failed (99: Cannot assign requested address)
Jan 18 02:36:12 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 18 02:36:12 www systemd[1]: Unit nginx.service entered failed state.
Jan 18 02:36:12 www systemd[1]: nginx.service failed.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5832
