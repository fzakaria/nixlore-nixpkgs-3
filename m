From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devpi-client: 2.3.2 -> 2.7.0
Date: Wed, 19 Oct 2016 18:31:22 +0000
Message-ID: <19699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19699
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am using devpi-common for my internal devpi packages and these require the latest version. Together with this i bumped the devpi-client to the latest version which provides a couple of enhancements.

Right now devpi-client will not build for py3k due to unicode errors but this is a no-issue because right now py2 is used by default. I have opened an issue for this at upstream ( https://bitbucket.org/hpk42/devpi/issues/374/unicodedecodeerror-when-building-for-py3k )
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19699
base-commit: 2c6faf39e68624d524543e30f7dfe7d49063e072
