From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] musl-utils: init, group various utilities sometimes needed
Date: Thu, 19 Apr 2018 22:42:17 +0000
Message-ID: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most important motivation was to provide the `iconv` utility
to satisfy docbook2x's need for it, particularly because that
package is now needed to build 'git' and so blocks many things.

Instead of adding another file containing another almost-identical
nix expression for building these tools, instead build them together
in a new combined package.

When #38822 is ready, we can just drop getconf/getent from this
(and perhaps rename to musl-iconv or something).

FWIW another alternative is to use `libiconvReal` as a nativeBuildInput
for docbook2x -- however it seems that may cause some problems with
mixing the utility from one libiconv with library from another.

Honestly, not sure if that's a real concern but seems
better to avoid it altogether with this instead :).

In the future we may want a top-level `iconv` package or to
provide this utility in the `libiconv` created for each platform.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39176
base-commit: cd5dfa1f883c9e7183e493f4dc35cbe624082676
