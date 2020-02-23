From: "pvdrz" <pvdrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] megasync: add -fpermissive to QMAKE_CXXFLAGS
Date: Sun, 23 Feb 2020 00:52:35 +0000
Message-ID: <80850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80850
X-GitHub-Login: pvdrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

building the `megasync` package using `nixos-ustable` fails with the following error:
```
error: 'int tgkill(pid_t, pid_t, int)' was declared 'extern' and later 'static'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Comments
- This fix was based on the changes done in the [megasync AUR package](https://aur.archlinux.org/packages/megasync/) (kudos to them)
- cc @michojel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80850
base-commit: 1462c33f62e96b2f3198b5a401440f3fd041556f
