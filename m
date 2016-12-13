From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shell_cmds: init at 198
Date: Tue, 13 Dec 2016 23:05:55 +0000
Message-ID: <21133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21133
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds Apple's shell_cmds which contains the following binaries:
- alias
- apply
- basename
- bg
- cd
- chroot
- command
- date
- dirname
- echo
- env
- false
- fc
- fg
- getopt
- getopts
- groups
- hash
- hexdump
- hostname
- id
- jobs
- jot
- kill
- killall
- lastcomm
- locate
- locate.bigram
- locate.code
- logname
- mktemp
- nice
- nohup
- od
- path_helper
- printenv
- printf
- pwd
- read
- renice
- script
- seq
- shlock
- sleep
- systime
- tee
- time
- true
- type
- ulimit
- umask
- unalias
- uname
- users
- wait
- what
- whereis
- which
- who
- whoami
- xargs
- yes

These are **disabled** currently because they don't build:
- w
- find
- su

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


fixes #11707

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21133
base-commit: 9871d3cb42b4cae9382a0a0fd87361e9d530e9b1
