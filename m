From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update src
Date: Mon, 20 Mar 2017 04:31:09 +0000
Message-ID: <24107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24107
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `src` package is broken, and out of date.

### Steps to reproduce the breakage (on 1.11)

1. Confirm that rcs is not available (`which rcs` => `which :  no rcs in ...`)
1. Install src (`nix-env -i src`)
1. Run a src operation dependent on RCS, e.g. `src version`
Output of this on my system is
```
src: 1.11
python: 2.7.13
/bin/sh: rcs: command not found
src: execution of 'rcs --version' failed: Command 'rcs --version' returned non-zero exit status 127
```
1.  Proper working behaivor is e.g. if rcs is installed via `nix-env -i rcs`
Output of this on my system (with the version bump) is
```
src: 1.12
python: 2.7.13
RCS: 5.9.4
```

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24107
base-commit: 93446a20600cd3b6c19182ea3f653a1ea2b2d305
