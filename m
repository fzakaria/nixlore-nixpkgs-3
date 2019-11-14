From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] john: copy rules
Date: Thu, 14 Nov 2019 16:19:04 +0000
Message-ID: <73408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73408
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, `john` fails to run with default settings. Simply running `$ john path/to/password.hash` results in:
```
fopen: /nix/store/lb1a1ch4hp1pr65rwmqzcx1xzhvy68sa-john-1.9.0-jumbo-1/share/john/rules/best64.rule: No such file or directory
```
This is because the `.rule` files weren't copied after the build.

###### Things done

This PR copies the rules from `run/rules` so that they are available to `john` at runtime.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73408
base-commit: ab397825bf3250d8dfbc904f2916512afe469107
