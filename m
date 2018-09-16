From: "jamesbroadhead" <jamesbroadhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration.pl:"reload user units" does not execute in user shell
Date: Sun, 16 Sep 2018 16:45:09 +0000
Message-ID: <46750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46750
X-GitHub-Login: jamesbroadhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nixos-rebuild switch --upgrade

... 
activating the configuration...
setting up /etc...
reloading user units for jbo...
/home/jbo/.git-completion.bash: line 2715: complete: command not found
/home/jbo/.git-completion.bash: line 2715: complete: command not found
/home/jbo/.bash_profile: line 114: set: vi: invalid option name
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
$ 
```
`set -o vi` is valid bash, and `complete` is a bash shell builtin.
This implies to me that the 'reloading user units does not happen in the same shell the user has selected.

Looks like the perl script uses the system default shell from `pkgs.stdenv` -- instead, it should probably select the users' default shell. 

### Steps to reproduce
Add `set -o vi` to ~/.bashrc for a user, then run 
`nixos-rebuild switch --upgrade`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03pre152634.218ce4de508 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46750
