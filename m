From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] winetricks: 20171222 -> 20180217
Date: Fri, 23 Feb 2018 07:53:24 +0000
Message-ID: <35384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35384
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

~~~~
$ nix-shell -I nixpkgs=/nix/nixpkgs -p winetricks --run 'winetricks --version'
20180217 - sha256sum: 54b9e96790d07b05dac265c35414bf89547829a49efe0c1ec9d3ddadf578d016
~~~~

Side note: Should `wineUnstable` be update to [3.2](https://dl.winehq.org/wine/source/3.x/) as well? The current [version](https://github.com/NixOS/nixpkgs/blob/a3c96fd4de3dc95a074919abce71620266d823b9/pkgs/misc/emulators/wine/sources.nix#L40) is 3.0 as same as `wineStable`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35384
base-commit: a3c96fd4de3dc95a074919abce71620266d823b9
