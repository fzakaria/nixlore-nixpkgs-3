From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_module/xss-lock:_add_package_to_systemPackages_when?= =?utf-8?q?_the_module_is_ena=E2=80=A6?=
Date: Tue, 14 Apr 2020 07:44:58 +0000
Message-ID: <85202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85202
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `xss-lock` was missing being added to `systemPackages` when it is enabled. I've checked with other modules, and they all seem to be added.

I've made this change from the `nixos-20.03` branch and tested it.

I'm pretty new to submitting changes to `nixpkgs`, don't hesitate to tell me if this is not the correct PR (I'm a bit lost between `master`, `nixos-20.03`, `release-20.03`, etc.)

cc @malyn

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85202
base-commit: 708cb6b307b04ad862cc50de792e57e7a4a8bb5a
