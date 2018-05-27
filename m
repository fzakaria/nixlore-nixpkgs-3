From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "sqlite{,-analyzer}: use the same src (#40945)"
Date: Sun, 27 May 2018 06:06:34 +0000
Message-ID: <41128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41128
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e28a586f94e77f22d943288ad84f88be23c587f8.

autoconf doesn't set things the same way,
and as a result it seems that Nix built against this
is prone to crashing.

Quick comparison of the build logs and output artifacts:

on master (and after this PR):
* -D_REENTRANT=1
* references __assert_fail so asserts are probably enabled.
  * (good thing IMO)
* references posix_fallocate64, strerror_r (glibc variant, and happily the posix/xsi variant as provided by musl)
* Nix built against it no longer crashes \o/

current staging (without this PR):
* nicer expression
* picks up malloc_usable_size, strchrnul, utime
* Nix built against this crashes

It's likely we can get the "best of both" with some effort/investigation,
but for now I suggest reverting this so it builds a working Nix again :).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41128
base-commit: 2760b2446242e7873962e5e6548bee95dfe35aff
