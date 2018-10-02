From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Tue, 02 Oct 2018 10:17:39 +0000
Message-ID: <47659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #47658

This release is not available as a mono build, so I tried to make it work with dotnet

## Current situation

By launching it manually it seems to be working as it is

### Fixed

I didn't manage to make it work yet, if you have any suggestion please make a comment.

Execution of `bin/emby` for now:
```
System.DllNotFoundException: Unable to load shared library 'sqlite3' or one of its dependencies.
```
Previously this was fixed by editing the file `SQLitePCLRaw.provider.sqlite3.dll.config`, but it is not present anymore and creating it doesn't have any effects.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47659
base-commit: 2c9265c95075170ad210ed5635ecffcd36db6b84
