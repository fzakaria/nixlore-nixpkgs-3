From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Update unmaintained packages
Date: Tue, 31 May 2016 10:52:41 +0000
Message-ID: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR updates a bunch of _unmaintained_ packages (as reported by monitor). I test-build all of these PRs (in the order they are committed) using a Debian 8 VM with nix installed. Details below.

I updated them by fetching the packages and running `nix-script update-package-def` (see [my nixos-scripts](https://github.com/matthiasbeyer/nixos-scripts))with appropriate flags for building etc. in a loop.

Please note that I did not execute them or test them in any way besides the build (`nix-build -A <pkg> --cores 8 -j 16`).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Details on the machine I used to build:
``` bash
m@banane:~$ uname -a
Linux banane 3.16.0-4-amd64 #1 SMP Debian 3.16.7-ckt25-2 (2016-04-08) x86_64 GNU/Linux
m@banane:~$ cat /etc/os-release 
PRETTY_NAME="Debian GNU/Linux 8 (jessie)"
NAME="Debian GNU/Linux"
VERSION_ID="8"
VERSION="8 (jessie)"
ID=debian
HOME_URL="http://www.debian.org/"
SUPPORT_URL="http://www.debian.org/support"
BUG_REPORT_URL="https://bugs.debian.org/"
m@banane:~$ nix-env --version
nix-env (Nix) 1.11.2
m@banane:~$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15856
base-commit: bac26e08dbb6622c39bba13047c54e80282d031d
