From: "anders-memsql" <anders-memsql@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl --user is broken
Date: Mon, 23 May 2016 21:14:15 +0000
Message-ID: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653
X-GitHub-Login: anders-memsql
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've just upgraded to the latest nixos-unstable, and now all systemctl commands fail when passed the --user option.
### Steps to reproduce
# reboot to get as clean a state as possible
```
$ systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
$ echo $?
1
```
## Technical details

$ nixos-version
16.09.git.cc41cb3M (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.cc41cb3M"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15653
