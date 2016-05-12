From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Thu, 12 May 2016 22:39:40 +0000
Message-ID: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This wraps mysqld to always include --basedir set to the nix store location. Without the --basedir argument, mysqld cannot find an error message i18n file, looking in `/not/a/real/dir` instead. This issue specifically affects akonadi from KDE's PIM suite. 

There is what seems to be a more complete solution in #8494 that seeks to take advantage of multiple-outputs, but that more complex solution is having trouble getting finished or merged (I don't understand some of the discussion). This PR solves the immediate problem and closes #1053. The output splitting fix can come when it's ready.

I've tested this on 16.03 with KDE PIM and a normal mysql service. It seems appropriate to me to merge into release since KDE PIM is currently broken on 16.03, but I'll leave that decision to someone wiser.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15421
base-commit: 6c2fbfbd7720446821be2a506cefcd1e0ff3b42d
