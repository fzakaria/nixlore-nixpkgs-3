From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service dhparams-init fails
Date: Sun, 05 Mar 2017 04:17:28 +0000
Message-ID: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ systemctl status dhparams-init.service
dhparams-init.service - Cleanup old Diffie-Hellman parameters
   Loaded: loaded (/nix/store/gkkk38lk3pmym1c02nphapcswp1grhz3-unit-dhparams-init.service/dhparams-init.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2017-03-05 04:58:04 CET; 9min ago
  Process: 3312 ExecStart=/nix/store/n2dxh3vsfjqkdhg81fkdr7p0ykpp6bk9-unit-script/bin/dhparams-init-start (code=exited, status=1/FAILURE)
 Main PID: 3312 (code=exited, status=1/FAILURE)
```

```
$ journalctl -u dhparams-init.service
Mar 05 04:58:04 maxwell systemd[1]: Starting Cleanup old Diffie-Hellman parameters...
Mar 05 04:58:04 maxwell dhparams-init-start[3312]: rmdir: failed to remove directory '/var/lib'
Mar 05 04:58:04 maxwell systemd[1]: dhparams-init.service: Main process exited, code=exited, status=1/FAILURE
```
Also, and more importantly, why is it trying to remove `/var/lib`?

### Steps to reproduce
I upgraded the system to latest unstable: i'm not sure why it gets started and what it's supposed to do.
Possibly because I have nginx with TLS enabled?

## Technical details

* System: 17.09 6011e3e
* Nix version: 1.11.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23508
