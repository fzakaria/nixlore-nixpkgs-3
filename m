From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vixie-cron: multiple issues with user crontabs
Date: Sun, 26 Jun 2016 14:23:19 +0000
Message-ID: <16518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16518
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vixie-cron features a `crontab` command which allows unprivileged users to load their own crontabs. This facility seems to be broken in two ways under NixOS:
1. `crontab mycrontab` is unable to install crontab but should to.
2. Cron jobs are executed with a broken default PATH.
## Steps to reproduce
### Unable to install user crontab

Calling `crontab mycrontab` results in a permission error:
```
[ckauhaus@crontest:~]$ crontab mycrontab 
cannot chdir(/var/cron), bailing out.
/var/cron: Permission denied
```
Funny enough, reading a user crontab via stdin works:
```
[ckauhaus@crontest:~]$ cat mycrontab | crontab -
```
### Inappropriate PATH during cron job execution

Cron jobs are executed by default with `PATH=/usr/bin:/bin`. This means that only `/bin/sh` and `/usr/bin/env` are callable by default.

Calling basic Linux utilities fails:
```
[ckauhaus@crontest:~]$ cat mycrontab
* * * * * ( date; ls -l ) &>> /tmp/cron.out

[ckauhaus@crontest:~]$ crontab - < mycrontab

[ckauhaus@crontest:~]$ cat /tmp/cron.out
/bin/sh: date: command not found
/bin/sh: ls: command not found
```
## Technical details
- System: 16.03.git.7312aafM (Emu)
- Nix version: 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16518
