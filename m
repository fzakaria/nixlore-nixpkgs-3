From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cht.sh: unstable-2018-11-02 -> unstable-2019-08-06
Date: Tue, 06 Aug 2019 22:54:10 +0000
Message-ID: <66237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66237
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Discovered [cht.sh](https://cht.sh/) but then realized the CLI doesn't have shell completions in the version available on nixpkgs.
They're sort of helpful when you get past 1,000 options.

Closure size:
```
/nix/store/plz5ab1xlgp1gkv26y3skrbf27w5ka26-cht.sh-unstable-2018-11-02     45469952
/nix/store/vy2xm234qaizjy1iz4p4xc08sp4v3bn5-cht.sh-unstable-2019-08-06     45481360
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66237
base-commit: a4c6a7b336bc859fab81a3fe926b7468cc46a911
