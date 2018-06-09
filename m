From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Sat, 09 Jun 2018 19:20:31 +0000
Message-ID: <41651.c395992438@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-395992438
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm [here is the config](https://github.com/magnetophon/nixosConfig/blob/master/machines/thinknix/default.nix), and here's the log:
```
bash -x nixos-rebuild test -I nixpkgs=$NIXPKGS                                                                                                                                           [21:18:23]
+ '[' -x /nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash ']'
+ export SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash
+ SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash
+ set -e
+ origArgs=("$@")
+ extraBuildFlags=()
+ action=
+ buildNix=1
+ fast=
+ rollback=
+ upgrade=
+ repair=
+ profile=/nix/var/nix/profiles/system
+ buildHost=
+ targetHost=
+ '[' 3 -gt 0 ']'
+ i=test
+ shift 1
+ case "$i" in
+ '[' test = dry-run ']'
+ action=test
+ '[' 2 -gt 0 ']'
+ i=-I
+ shift 1
+ case "$i" in
+ j=nixpkgs=/home/bart/source/nixpkgs/
+ shift 1
+ extraBuildFlags+=("$i" "$j")
+ '[' 0 -gt 0 ']'
+ '[' -z '' -a -n '' ']'
+ '[' '' = localhost ']'
+ '[' '' = localhost ']'
+ '[' -z test ']'
+ canRun=
+ '[' test = switch -o test = boot -o test = test ']'
+ canRun=1
+ '[' -n '' -a -z '' ']'
+ '[' -z '' ']'
+ export PATH=/nix/store/j86jzz7hmcy305xn6zx33933zshi2v2i-nix-2.0.2/bin:/home/bart/bin:/run/wrappers/bin:/home/bart/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/bart/bin
+ PATH=/nix/store/j86jzz7hmcy305xn6zx33933zshi2v2i-nix-2.0.2/bin:/home/bart/bin:/run/wrappers/bin:/home/bart/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/bart/bin
+ '[' -z '' -a -n 1 -a -z '' ']'
++ nix-build --no-out-link --expr 'with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild' -I nixpkgs=/home/bart/source/nixpkgs/
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
+ p=/nix/store/swlmjq8mjvpiibhjwx98dpgm785b9xwd-nixos-rebuild
+ export _NIXOS_REBUILD_REEXEC=1
+ _NIXOS_REBUILD_REEXEC=1
+ exec /nix/store/swlmjq8mjvpiibhjwx98dpgm785b9xwd-nixos-rebuild/bin/nixos-rebuild test -I nixpkgs=/home/bart/source/nixpkgs/
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/6hrl08b0ia0lvvvqvjxwv7hcgn25xrmj-guitarix2-0.37.1.tar.xz.drv
  /nix/store/0ly37fsnc9q7lz8smigwqj40c8l2bqg9-guitarix-0.37.1.drv
  /nix/store/gcbx6dqkbnsc9jkc14yf3mbdswr0rzn3-nixos-version.drv
  /nix/store/imzvfkm9r5n0vvbrayydpys2lfxw9d71-source.drv
  /nix/store/xjs1fvf3iwzsbl1408d66cpg9yprq1x2-xdg-utils-1.1.2.drv
  /nix/store/sv2r436b3992r5jpl19fr62lfcmqb1d7-system-path.drv
  /nix/store/1c46xr0w96h0q2afwfdd3l1d59clydjq-set-environment.drv
  /nix/store/1cljgc43nrnwr5rld7f8ppfdmav2w3f9-etc-zshenv.drv
  /nix/store/24m1pskvjad9bxin8clba0ijvwmlwylg-issue.drv
  /nix/store/f5rl254zrzsalq6wjy1apqimvc7w8slp-etc-profile.drv
  /nix/store/v126bhnq18kby5hn75769p1vip86s5q5-dbus-1.drv
  /nix/store/hr6sciqagjbhfclvhvyc341w8031ycy4-unit-dbus.service.drv
  /nix/store/n62zdk8q1dgd7ilpj56yzfa2lai3m126-unit-systemd-fsck-.service.drv
  /nix/store/zid39l515xnn7gigk483m9x53z90j0rn-unit-polkit.service.drv
  /nix/store/m0nm3dplapfqj0kmfkjnrjqd82sfw6r6-system-units.drv
  /nix/store/ifc24563dlx2him5hxfilhii6h42v26b-unit-emacs.service.drv
  /nix/store/qwspf8ibagapaza4amm3vpc0rw19fz0g-user-units.drv
  /nix/store/2wlh49cjv8ah81d6d9k8iag92n2x41zj-etc.drv
  /nix/store/gfdv5jrl8ax7xbm9x7b86i6ahkw3m1im-nixos-system-thinknix-18.09.git.696c6be.drv
building '/nix/store/24m1pskvjad9bxin8clba0ijvwmlwylg-issue.drv'...
building '/nix/store/gcbx6dqkbnsc9jkc14yf3mbdswr0rzn3-nixos-version.drv'...
error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
```
