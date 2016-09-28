From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Wed, 28 Sep 2016 18:38:41 +0000
Message-ID: <19050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We often use Nix to write in-place shell scripts. This patch adds writeShellScriptBin which enables basic syntax-checking for such a scripts.

More detailed, it does the following:
1. Assuming caller-supplied `text` is a shell-script, adds '#!${stdenv.shell}' header
2. Calls underlying `writeScriptBin` function
3. Calls `sh -n` to check the basic syntax
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19050
base-commit: 6505c6e3df519bbf800f302e9ba14923b9dabee5
