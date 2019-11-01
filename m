From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [19.09] rPackages.RMariaDB, rPackages.RMySQL: Fix builds
Date: Fri, 01 Nov 2019 09:19:07 +0000
Message-ID: <72413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72413
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`rPackages.RMySQL` was failing to build for me.
When searching for this problem I came cross issue #62412  whichshowed that `rPackages.RMariaDB` was failing to build as well.

It looks like both packages needed to depend on the `dev` output of the `mariadb.connector-c` and `mysql.connector-c`. `RMariaDB` also needed `patchShebangs` for its configure script.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

Tested this on NixOS 19.09 as well as a multi-user Nix installation on an Ubuntu machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72413
base-commit: 02ad40a8ff637b6c42167017abd9fed5aae6c5c2
