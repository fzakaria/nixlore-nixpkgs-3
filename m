From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Fri, 04 Dec 2020 20:53:52 +0000
Message-ID: <81634.c739014564@nixpkgs.nixlore.dev>
In-Reply-To: <81634@nixpkgs.nixlore.dev>
References: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634#issuecomment-739014564
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this recently, luckily on a personal website that's being rebuilt right now.
Not sure if I'm doing something wrong, but can't seem to get this working:
```
[root@nix:/home/git]# find / -name supermar.in
/var/www/supermar.in
/var/lib/acme/supermar.in
/var/lib/acme/.lego/supermar.in
^C

[root@nix:/home/git]# ls -la /var/lib/acme/supermar.in/
total 24
drwx------ 2 nginx nginx 4096 Nov 21 19:19 .
drwxr-xr-x 6 root  root  4096 Nov 21 19:25 ..
lrwxrwxrwx 1 nginx nginx   13 Nov 21 19:19 cert.pem -> fullchain.pem
-rw------- 1 nginx nginx 1680 Nov 21 19:19 chain.pem
-rw------- 1 nginx nginx 3262 Nov 21 19:19 fullchain.pem
-rw------- 1 nginx nginx 3489 Nov 21 19:19 full.pem
-rw------- 1 nginx nginx  227 Nov 21 19:19 key.pem

[root@nix:/home/git]# systemctl clean acme-supermar.in.service
Failed to clean unit acme-supermar.in.service: No matching resources found.
```
```
[root@nix:/home/git]# systemctl status acme-supermar.in.service
● acme-supermar.in.service - Renew ACME Certificate for supermar.in
   Loaded: loaded (/nix/store/srj75amm6pbgmxnil6r3yab66vp9gwjj-unit-acme-supermar.in.service/acme-supermar.in.service; enabled; vendor preset:>
   Active: inactive (dead) since Fri 2020-12-04 20:48:20 UTC; 6s ago
  Process: 23860 ExecStart=/nix/store/2n4f9v9bzv95hg3zip258g2nf5ahv5cs-acme-start (code=exited, status=0/SUCCESS)
  Process: 23866 ExecStartPost=/nix/store/h75f7si22692znj500v3gwbbzia08rr8-acme-post-start (code=exited, status=0/SUCCESS)
 Main PID: 23860 (code=exited, status=0/SUCCESS)
       IP: 4.6K in, 978B out
      CPU: 66ms

Dec 04 20:48:20 nix systemd[1]: Starting Renew ACME Certificate for supermar.in...
Dec 04 20:48:20 nix 2n4f9v9bzv95hg3zip258g2nf5ahv5cs-acme-start[23860]: 2020/12/04 20:48:20 [supermar.in] The certificate expires in 76 days, >
Dec 04 20:48:20 nix systemd[1]: acme-supermar.in.service: Succeeded.
Dec 04 20:48:20 nix systemd[1]: Started Renew ACME Certificate for supermar.in.
Dec 04 20:48:20 nix systemd[1]: acme-supermar.in.service: Consumed 66ms CPU time, received 4.5K IP traffic, sent 978B IP traffic.
```
