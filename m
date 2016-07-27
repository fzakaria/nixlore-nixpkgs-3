From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: add up/down scripts for xl2tpd
Date: Wed, 27 Jul 2016 18:18:17 +0000
Message-ID: <17037.c235673276@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037#issuecomment-235673276
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz, without `libredirect` fix, `pppd` starts ip-up/down scripts from wrong location (`/etc/ppp` instead of `/etc/xl2tpd/ppp`). If I don't use up/down scripts, `pppd` works fine.
`killall pppd` is a bad idea, I agree. But without it, I see that `xl2tpd` can't correctly stop `pppd` instances. Several reconnects lead to leaking of `pppd` instances. E.g., my xl2tpd session (tested `xl2tpd` as client side):
``` bash
[root@isharonov-pc:~]# systemctl status xl2tpd.service 
● xl2tpd.service - xl2tpd server
   Loaded: loaded (/nix/store/ns226jhkhcxi7bcgvks2i9xjzvwm8bzn-unit-xl2tpd.service/xl2tpd.service; bad; vendor preset: enabled)
   Active: active (running) since Wed 2016-07-27 16:25:08 MSK; 5s ago
  Process: 27607 ExecStartPre=/nix/store/q5kgx455njs3sb7x2ipiw9cb98s69g20-unit-script/bin/xl2tpd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 27620 (xl2tpd)
   CGroup: /system.slice/xl2tpd.service
           ├─27620 /nix/store/cv95khbphscrcnrdcdx8fxmrn3s1rhmh-xl2tpd-1.3.7/bin/xl2tpd -D -c /nix/store/4hs001z1k3w8nbkf2qhx2w5yjk42vl30-xl2tpd.conf -s /etc/xl2tpd/l2tp-secrets -p /run/xl2tpd/pid -C /run/xl2tpd/control
           └─27622 /nix/store/fygj25ghyzcs9kibgwj6xq0qm4kqza1h-ppp-2.4.7/sbin/pppd /dev/pts/1 passive nodetach : debug file /nix/store/7d5w161ih5sm2mqv50fxi4j5hv9grfiy-mega-mega-pppd.conf

Jul 27 16:25:08 isharonov-pc pppd[27622]: rcvd [CCP ConfNak id=0x2 <mppe +H -M -S +L -D -C>]
Jul 27 16:25:08 isharonov-pc pppd[27622]: sent [CCP ConfReq id=0x3]
Jul 27 16:25:08 isharonov-pc pppd[27622]: rcvd [IPCP ConfAck id=0x3 <addr 192.168.242.14> <ms-dns1 192.168.1.30> <ms-dns2 80.90.126.250>]
Jul 27 16:25:08 isharonov-pc pppd[27622]: local  IP address 192.168.242.14
Jul 27 16:25:08 isharonov-pc pppd[27622]: remote IP address 192.168.242.1
Jul 27 16:25:08 isharonov-pc pppd[27622]: primary   DNS address 192.168.1.30
Jul 27 16:25:08 isharonov-pc pppd[27622]: secondary DNS address 80.90.126.250
Jul 27 16:25:08 isharonov-pc pppd[27622]: rcvd [CCP ConfNak id=0x3 <mppe +H -M -S -L -D -C>]
Jul 27 16:25:08 isharonov-pc pppd[27622]: sent [CCP ConfReq id=0x4]
Jul 27 16:25:08 isharonov-pc pppd[27622]: rcvd [CCP ConfAck id=0x4]

[root@isharonov-pc:~]# systemctl stop xl2tpd.service 

[root@isharonov-pc:~]# systemctl status xl2tpd.service 
● xl2tpd.service - xl2tpd server
   Loaded: loaded (/nix/store/ns226jhkhcxi7bcgvks2i9xjzvwm8bzn-unit-xl2tpd.service/xl2tpd.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2016-07-27 16:25:26 MSK; 1s ago
  Process: 27620 ExecStart=/nix/store/hznym1lfyah7dc9finn76hc8c49xh99d-xl2tpd-ppp-wrapped/bin/xl2tpd -D -c /nix/store/4hs001z1k3w8nbkf2qhx2w5yjk42vl30-xl2tpd.conf -s /etc/xl2tpd/l2tp-secrets -p /run/xl2tpd/pid -C /run/xl2tpd/control (cod
  Process: 27607 ExecStartPre=/nix/store/q5kgx455njs3sb7x2ipiw9cb98s69g20-unit-script/bin/xl2tpd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 27620 (code=exited, status=1/FAILURE)
   CGroup: /system.slice/xl2tpd.service
           └─27622 /nix/store/fygj25ghyzcs9kibgwj6xq0qm4kqza1h-ppp-2.4.7/sbin/pppd /dev/pts/1 passive nodetach : debug file /nix/store/7d5w161ih5sm2mqv50fxi4j5hv9grfiy-mega-mega-pppd.conf

Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
Jul 27 16:25:26 isharonov-pc pppd[27622]: Failed to open /dev/pts/1: No such file or directory
```
