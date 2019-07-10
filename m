From: "VS-X" <VS-X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Wed, 10 Jul 2019 06:51:19 +0000
Message-ID: <64475.c509933446@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-509933446
X-GitHub-Login: VS-X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the journalctl log
```
Jul 10 09:52:21 vs-5530 systemd[1]: Starting Intel Undervolting Service...
Jul 10 09:52:21 vs-5530 undervolt[27542]: usage: undervolt [-h] [-v] [-f] [-r] [-t TEMP] [--temp-bat TEMP_BAT]
Jul 10 09:52:21 vs-5530 undervolt[27542]:                  [--throttlestop THROTTLESTOP] [--tsindex TSINDEX]
Jul 10 09:52:21 vs-5530 undervolt[27542]:                  [--core CORE] [--gpu GPU] [--cache CACHE] [--uncore UNCORE]
Jul 10 09:52:21 vs-5530 undervolt[27542]:                  [--analogio ANALOGIO]
Jul 10 09:52:21 vs-5530 undervolt[27542]: undervolt: error: unrecognized arguments: Restart=no
Jul 10 09:52:21 vs-5530 systemd[1]: undervolt.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Jul 10 09:52:21 vs-5530 systemd[1]: undervolt.service: Failed with result 'exit-code'.
Jul 10 09:52:21 vs-5530 systemd[1]: Failed to start Intel Undervolting Service.
```
and the unit file itself:

```
[Unit]
Description=Intel Undervolting Service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1ffk1bcl759jrn0xs5n9dpp65m86xa0m-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/l33nffydwr7890mfcp6wwh56y692625y-undervolt-0.2.9/bin:/nix/store/i9cmf4j5ngnw53a5ci3y6ivqsq6qqgxl-coreutils-8.31/bin:/nix/store/9sn8a7w61ggyn4hz236if809l8pgqz2g-findutils-4.6.0/bin:/nix/store/n36nlzz27ibdvhir19dnf271xwxx4pp6-gnugrep-3.3/bin:/nix/store/nxka07915gh8g6d9as7w3w8vvsa7pkwr-gnused-4.7/bin:/nix/store/hach8csknszq07jfv8bdgqhgwmj7bcz7-systemd-242/bin:/nix/store/l33nffydwr7890mfcp6wwh56y692625y-undervolt-0.2.9/sbin:/nix/store/i9cmf4j5ngnw53a5ci3y6ivqsq6qqgxl-coreutils-8.31/sbin:/nix/store/9sn8a7w61ggyn4hz236if809l8pgqz2g-findutils-4.6.0/sbin:/nix/store/n36nlzz27ibdvhir19dnf271xwxx4pp6-gnugrep-3.3/sbin:/nix/store/nxka07915gh8g6d9as7w3w8vvsa7pkwr-gnused-4.7/sbin:/nix/store/hach8csknszq07jfv8bdgqhgwmj7bcz7-systemd-242/sbin"
Environment="TZDIR=/nix/store/y7nadwy081wkvfw4izcw29fyp4lz47l3-tzdata-2019a/share/zoneinfo"



ExecStart=/nix/store/l33nffydwr7890mfcp6wwh56y692625y-undervolt-0.2.9/bin/undervolt \
   \
  --core -100 \
  --cache -100 \
  --gpu -75 \
  --uncore -100 \
  --analogio -100 \
   \
   \


Restart=no
Type=oneshot
```
