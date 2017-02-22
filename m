From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Wed, 22 Feb 2017 12:57:59 +0000
Message-ID: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Reduce the complexity of default.nix for bazel.

The main issues I found were:

*  Dependence on /bin/bash everywhere.
*  Symlink recursion at build time.

For the former I manually patched a bunch of the shell scripts and the main Java command helper.  The patch could probably be pruned down to a handful of places if we don't care about the tests.

For the latter I set TMPDIR=/tmp before compiling.  This is ugly and I welcome a better solution.

I'm also not clear on how necessary propagatedBuildInputs is, or whether this works on Darwin.  I would appreciate some help/advice there.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23074
base-commit: 6c37a92b2bdb77465b9486e904b83895b2b45596
