From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running `nixos-rebuild switch` in a non-existant directory prints errors
Date: Wed, 14 Nov 2018 09:57:43 +0000
Message-ID: <50345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been stuck trying to use ghci on a cabal project, so I decided to switch to stack and mistakenly ran `nixos-rebuild switch` on a directory that didn't exist anymore.

Also I found out afterwards that I was in the nix-shell environment like this (I'm still very new with nixos):
```
[nix-shell@<pwd here>]$
```
The output of `nixos-rebuild switch`:
```
[nix-shell:~/Documents/ensiie/mal/tp]$ sudo nixos-rebuild switch
[sudo] password for llaurence: 
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/1gh47jc3gmijyk1qbj876ajrapi3hjps-system-path.drv
  /nix/store/9a8p2xbjyaivpgdi359rbrjbn1zbjl4w-dbus-1.drv
  /nix/store/n8wf51dj0yyhsdkd2pkcvns42ysws8wv-unit-dbus.service.drv
  /nix/store/akl5p5261x5jlsz8n7xwfc10a2dp82ak-user-units.drv
  /nix/store/5w19mjpq0cq00nv0av2xc1m9382dipcb-unit-polkit.service.drv
  /nix/store/5x2kkd9lwfdh79434094nl3h57kwfasz-unit-accounts-daemon.service.drv
  /nix/store/jswqyzs6vnaf4fpvvj9r3fhdh6zq32gy-unit-dbus.service.drv
  /nix/store/w3dq2dqa52s4m20px1wsh0zc0c4h158f-unit-systemd-fsck-.service.drv
  /nix/store/la045wv6za10qpab38yd4rpd8f17g5z7-system-units.drv
  /nix/store/0ydkiz332z0rqcaypcdgqqjbvpwrzl51-etc.drv
  /nix/store/4xszsi8crjpn1p9d9d3amwr6jnwghz6l-nixos-system-acer-18.09.1228.a4c4cbb613c.drv
these paths will be fetched (3.50 MiB download, 24.44 MiB unpacked):
  /nix/store/98vzkh33gxs00hl9jxrhisxfl6yzn6fx-stack-1.7.1
copying path '/nix/store/98vzkh33gxs00hl9jxrhisxfl6yzn6fx-stack-1.7.1' from 'https://cache.nixos.org'...
building '/nix/store/1gh47jc3gmijyk1qbj876ajrapi3hjps-system-path.drv'...
collision between `/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/bin/resolvconf' and `/nix/store/6rnjva0v7diwwn747ccbvmglib1dqgv8-openresolv-3.9.0/bin/resolvconf'
collision between `/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/sbin/resolvconf' and `/nix/store/6rnjva0v7diwwn747ccbvmglib1dqgv8-openresolv-3.9.0/sbin/resolvconf'
created 8445 symlinks in user environment
building '/nix/store/9a8p2xbjyaivpgdi359rbrjbn1zbjl4w-dbus-1.drv'...
building '/nix/store/5x2kkd9lwfdh79434094nl3h57kwfasz-unit-accounts-daemon.service.drv'...
building '/nix/store/5w19mjpq0cq00nv0av2xc1m9382dipcb-unit-polkit.service.drv'...
building '/nix/store/w3dq2dqa52s4m20px1wsh0zc0c4h158f-unit-systemd-fsck-.service.drv'...
building '/nix/store/jswqyzs6vnaf4fpvvj9r3fhdh6zq32gy-unit-dbus.service.drv'...
building '/nix/store/n8wf51dj0yyhsdkd2pkcvns42ysws8wv-unit-dbus.service.drv'...
building '/nix/store/la045wv6za10qpab38yd4rpd8f17g5z7-system-units.drv'...
building '/nix/store/akl5p5261x5jlsz8n7xwfc10a2dp82ak-user-units.drv'...
building '/nix/store/0ydkiz332z0rqcaypcdgqqjbvpwrzl51-etc.drv'...
building '/nix/store/4xszsi8crjpn1p9d9d3amwr6jnwghz6l-nixos-system-acer-18.09.1228.a4c4cbb613c.drv'...
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
updating GRUB 2 menu...
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory

[...]

shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
Found Windows 7 on /dev/sda1
cannot fetch initial working directory: No such file or directory at /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/lib/perl5/5.28.0/File/Temp.pm line 784.
stopping the following units: accounts-daemon.service
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-855e1a47\x2d8df2\x2d44b9\x2dbdce\x2df585bd413020.service
activating the configuration...
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
setting up /etc...
Use of uninitialized value $cwd_untainted in chdir at /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/lib/perl5/5.28.0/File/Find.pm line 282.
Use of uninitialized value $cwd in concatenation (.) or string at /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/lib/perl5/5.28.0/File/Find.pm line 283.
Can't cd to : No such file or directory
Activation script snippet 'etc' failed (2)
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
chdir: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
chdir: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
/nix/store/6rnjva0v7diwwn747ccbvmglib1dqgv8-openresolv-3.9.0/sbin/.resolvconf-wrapped: line 922: cd: /home/llaurence/Documents/ensiie/mal/tp: No such file or directory
chdir: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
reloading user units for llaurence...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
warning: error(s) occurred while switching to the new configuration
```
### Steps to reproduce

If the nix-shell misstep isn't related:

- Change `/etc/nixos/configuration.nix` (?)
- In a first shell, make a directory and cd into it
- In a second shell, delete the directory
- In the first shell, run `nixos-rebuild switch`

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I entered the `nix-shell` environment with `nix-shell release.nix` where `release.nix` is:
```
let
  pkgs = import <nixpkgs> { };
in
  { project1 = pkgs.haskell.packages.ghc843.callPackage ./default.nix { };
  }
```
and `default.nix` is a file generated by `cabal2nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50345
