From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd service broken on NixOS
Date: Sun, 17 Dec 2017 13:33:47 +0000
Message-ID: <32757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32757
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have updated to master recently and my nscd service no longer starts.


### Steps to reproduce
Update NixOS to 84cfcb81eb82fd910f00d3846918f915c33554bc I guess. 


## Technical details
```
[shana@lenalee:~/programming/nixpkgs]$ sudo systemctl status nscd
● nscd.service - Name Service Cache Daemon
   Loaded: loaded (/nix/store/cqhbkh0zd80idwh3q8bdmg3cd8nfw90x-unit-nscd.service/nscd.service; enabled; vendor preset: enabled)
   Active: activating (start-post) since Sun 2017-12-17 13:28:41 GMT; 1min 6s ago
  Process: 9970 ExecStart=nscd (code=exited, status=0/SUCCESS)
  Process: 9966 ExecStartPre=/nix/store/mc3wkbmc8s94zafyklyvpxa9id9rp74h-unit-script/bin/nscd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 9971 (nscd); Control PID: 9980 (nscd-post-start)
    Tasks: 15 (limit: 4915)
   Memory: 5.2M
      CPU: 436ms
   CGroup: /system.slice/nscd.service
           ├─9971 nscd
           └─control
             ├─ 9980 /nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash -e /nix/store/rs29avxshfvp1cmr7r77vh3f0aray2c3-unit-script/bin/nscd-post-start
             └─14555 sleep 0.2

Dec 17 13:29:46 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:46 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:46 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:47 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:47 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:47 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:47 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:47 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:48 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
Dec 17 13:29:48 lenalee nscd-post-start[9980]: /nix/store/ri6xbwshr2alvbnqa5pnbirpssy1kj32-glibc-2.26-75-bin/sbin/nscd: cannot read statistics data: Invalid argument
```


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.6, NixOS, 18.03.git.1a98fc4 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5810_5d5b931f`
 - nixpkgs: `/home/shana/programming/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32757
