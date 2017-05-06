From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS Event Daemon Service Not Working - error (Reason: Invalid argument)
Date: Sat, 06 May 2017 21:28:57 +0000
Message-ID: <25566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25566
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ZFS Event Daemon, or zed, doesn't seem to be working. My service is inactive with the error message: 

```
zed.service
   Loaded: error (Reason: Invalid argument)
   Active: inactive (dead)
```

This is what the service looks like: 

```
systemctl cat zed
# /nix/store/ads9pcrf33mzg3l4c9d61qdwa08jj188-unit-zed.service/zed.service
[Unit]
After=systemd-modules-load.service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mry6hpzxg44idk6pmqhcjvxzr665y43p-glibc-locales-2.25/lib/locale/local
Environment="PATH=/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin:/nix/store/dqzqrrampaf665l
Environment="TZDIR=/nix/store/ib356ccx25xixzjmj0fmgdv61kj1f398-tzdata-2016j/share/zoneinfo" 

```
The file it references at the top is: 

```
cat /nix/store/ads9pcrf33mzg3l4c9d61qdwa08jj188-unit-zed.service/zed.service               john@atom
[sudo] password for john: 
[Unit]
After=systemd-modules-load.service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mry6hpzxg44idk6pmqhcjvxzr665y43p-glibc-locales-2.25/lib/locale/locale-archive"
Environment="PATH=/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin:/nix/store/dqzqrrampaf665laggc4ng33dfbxv5q7-findutils-4.6.0/bin:/nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/bin:/nix/store/2nzkvn5b9jxdj75mgw6cdvpl6438sdqw-gnused-4.4/bin:/nix/store/7jkg3rx9z5j8i34pm2bcfb0m59fjfwnv-systemd-232/bin:/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/sbin:/nix/store/dqzqrrampaf665laggc4ng33dfbxv5q7-findutils-4.6.0/sbin:/nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/sbin:/nix/store/2nzkvn5b9jxdj75mgw6cdvpl6438sdqw-gnused-4.4/sbin:/nix/store/7jkg3rx9z5j8i34pm2bcfb0m59fjfwnv-systemd-232/sbin"
Environment="TZDIR=/nix/store/ib356ccx25xixzjmj0fmgdv61kj1f398-tzdata-2016j/share/zoneinfo"

```
## Technical details

* System: (NixOS: 17.03.1091.dc7dc77cde (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.1091.dc7dc77cde")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25566
