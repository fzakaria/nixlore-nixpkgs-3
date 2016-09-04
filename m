From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add (some) PHP-extensions embedding JavaScript engines
Date: Sun, 04 Sep 2016 17:59:07 +0000
Message-ID: <18295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18295
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been playing around with all of these and they aren't currently packaged :)

This pull request adds three PHP extensions:
- _spidermonkey_ embeds PHP 5 with Spidermonkey JavaScript engine
- _V8_ is a pretty new extension embedding V8 engine with PHP 7 on a pretty low level
- _v8js_ is another extension embedding V8 with PHP 7, yet more opinionated and on a higher level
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)  [n/a]
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18295
base-commit: 393e646e4fab06b58542ace3ca2a90eab22c809d
