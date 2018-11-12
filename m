From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DynamicUser is broken
Date: Mon, 12 Nov 2018 15:39:25 +0000
Message-ID: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, `DynamicUser` seems to be broken.  I thought this was a systemd
issue, but they claim it's because we misconfigured `nss-systemd`. 
https://github.com/systemd/systemd/issues/10740

However, I thought we configured this correctly since `18.09` since this commit
https://github.com/NixOS/nixpkgs/commit/72a64ea4f1f32d77b1fd34eb07efc904ae415f6b

and 

```
[arian@t430s:~/Projects/rfcs]$ cat /etc/nsswitch.conf 
passwd:    files mymachines systemd
group:     files mymachines systemd
shadow:    files

hosts:     files mymachines dns myhostname
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```

seems to indeed confirm this. Yet `DynamicUser` is still currently broken in `18.09`.

I have a feeling `nscd` isn't correctly loading `nss_modules` that aren't shipped with `glibc`.
This would mean `mymachines` and `myhostname` aren't loaded either if that's the case



### Steps to reproduce

```
$ sudo systemd-run --pty --property=DynamicUser=yes --property=User=iamatest whoami
Running as unit: run-u347.service
Press ^] three times within 1s to disconnect TTY.
/run/current-system/sw/bin/whoami: cannot find name for user ID 63915

```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50273
