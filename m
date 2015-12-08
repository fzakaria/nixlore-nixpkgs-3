From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 17:43:55 +0000
Message-ID: <1248.c162957954@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162957954
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to systemd nscd is OK:

```
$ systemctl status nscd
● nscd.service - Name Service Cache Daemon
   Loaded: loaded (/nix/store/45zzi8f1xvbnbxncnv4wvc9vxf6sn5vr-unit-nscd.service/nscd.service)
   Active: active (running) since Tue 2015-12-08 10:30:50 CET; 7h ago
  Process: 4316 ExecStartPost=/nix/store/10jz3ahw5x4rbkhin5wk3pbmkgy8i92w-unit-script/bin/nscd-post-start (code=exited, status=0/SUCCESS)
  Process: 4303 ExecStart=nscd -f /nix/store/cpkw5czpxpyp13kjp617yakmch3r99pw-nscd.conf (code=exited, status=0/SUCCESS)
  Process: 4292 ExecStartPre=/nix/store/zsdsanz1z1hjzzg96m6i26yr6m8qxqzk-unit-script/bin/nscd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 4306 (nscd)
   CGroup: /system.slice/nscd.service
           └─4306 nscd -f /nix/store/cpkw5czpxpyp13kjp617yakmch3r99pw-nscd.conf
```
