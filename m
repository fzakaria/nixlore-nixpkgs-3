From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xss-lock: improve locker options passing
Date: Sat, 11 May 2019 17:13:49 +0000
Message-ID: <61311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61311
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Noob alert: This is my first PR to nixpkgs.*

###### Motivation for this change
Currently, command line arguments can't be passed in `locker` easily without workarounds.

```nix
# Doesn't work
programs.xss-lock.lockerCommand = "${pkgs.xlockmore}/bin/xlock -mode ant";
```

This is because xss-lock doesn't recognize these are locker arguments.

```nix
# Works but seems hacky
programs.xss-lock.lockerCommand = "-- ${pkgs.xlockmore}/bin/xlock -mode ant";
```

###### Things done

In short:

- allow locker options without hacks
- add extraOptions

Locker is now separated by `--`. Because of this one can no longer abuse `locker` option to pass arguments to `xss-lock` and therefore new option `extraOptions` was added to pass options to `xss-lock`

**This is a breaking change for configurations which used workaround described**

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61311
base-commit: 8ce538a70ff78cb0aa69b84eb1fcdebfe5983585
