From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.offlineimap.path having no effect?
Date: Fri, 19 May 2017 14:44:49 +0000
Message-ID: <25922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25922
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to use offlineimap service with a configuration that requires `gpg` on the path to retrieve credentials from an encrypted file. If I'm understanding correctly:

```
  services.offlineimap.path = [ pkgs.gnupg1 ];
```

should make it available but doesn't appear to have any effect:

```
$ systemctl --user status offlineimap  
● offlineimap.service - Offlineimap: a software to dispose your mailbox(es) as a local Maildir(s)
   Loaded: loaded (/nix/store/zrvxgq7xbs8z9h6zh9g1mmsb5fbphkhn-unit-offlineimap.service/offlineimap.service; static; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2017-05-19 15:33:01 BST; 2s ago
  Process: 13808 ExecStart=/nix/store/sg0d1qvmag6cnfr2xr4f4wa406i8qy65-offlineimap-7.0.13/bin/offlineimap -u syslog -o -1 (code=exited, status=1/FAILURE)
 Main PID: 13808 (code=exited, status=1/FAILURE)

May 19 15:33:01 laptop offlineimap[13808]: sh: gpg: command not found
$ cat /nix/store/zrvxgq7xbs8z9h6zh9g1mmsb5fbphkhn-unit-offlineimap.service/offlineimap.service
[Unit]
Description=Offlineimap: a software to dispose your mailbox(es) as a local Maildir(s)

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mry6hpzxg44idk6pmqhcjvxzr665y43p-glibc-locales-2.25/lib/locale/locale-archive"
Environment="PATH=/nix/store/3n3r10921c0mzfrq64hc4m2jzjk13qpr-python-2.7.13/bin:/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin:/nix/store/dqzqrrampaf665laggc4ng33dfbxv5q7-findutils-4.6.0/bin:/nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/bin:/nix/store/2nzkvn5b9jxdj75mgw6cdvpl6438sdqw-gnused-4.4/bin:/nix/store/px7a1kq4prjzw17c9pppssdmibqqdm2p-systemd-232/bin:/nix/store/3n3r10921c0mzfrq64hc4m2jzjk13qpr-python-2.7.13/sbin:/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/sbin:/nix/store/dqzqrrampaf665laggc4ng33dfbxv5q7-findutils-4.6.0/sbin:/nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/sbin:/nix/store/2nzkvn5b9jxdj75mgw6cdvpl6438sdqw-gnused-4.4/sbin:/nix/store/px7a1kq4prjzw17c9pppssdmibqqdm2p-systemd-232/sbin"
Environment="TZDIR=/nix/store/ib356ccx25xixzjmj0fmgdv61kj1f398-tzdata-2016j/share/zoneinfo"



ExecStart=/nix/store/sg0d1qvmag6cnfr2xr4f4wa406i8qy65-offlineimap-7.0.13/bin/offlineimap -u syslog -o -1
TimeoutStartSec=120sec
Type=oneshot
```

### Steps to reproduce

1. Add:
   ```
   services.offlineimap.install = true;
   services.offlineimap.path = [ pkgs.gnupg1 ];
    ```
   to /etc/nixos/configuration.nix.
2. Setup authentication as described [here](https://gist.github.com/areina/3879626#configure).

## Technical details

* System: 17.03.git.22da5d0246 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.git.22da5d0246
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25922
