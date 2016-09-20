From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Tue, 20 Sep 2016 03:21:43 +0000
Message-ID: <18774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The last xsel release was in 2008. Since then, a number of bugs have
been fixed. For example, pasting a moderately sized chunk of text (>4000 chars)
into chrome would cause the current tab to hang indefinitely.

A couple examples in the wild:
- https://github.com/kfish/xsel/issues/14
- https://github.com/kfish/xsel/issues/13
- https://github.com/kfish/xsel/pull/16
- https://bugs.chromium.org/p/chromium/issues/detail?id=515401
- https://github.com/electron/electron/issues/3116
- https://github.com/neovim/neovim/issues/4719
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18774
base-commit: 46f37ae78ccec62a62424572da33f75f9a3b841e
