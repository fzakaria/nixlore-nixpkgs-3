From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Thu, 26 Dec 2019 20:56:03 +0000
Message-ID: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Continuing from @dsg22's work in https://github.com/NixOS/nixpkgs/commit/077934e1928f7cbfa7f4391f960dce3807515c5e, today I noticed that with a downloadDir pointing e.g to  `${homeDir}/Downloads` (The default), it's impossible to `cd` to it since the `${homeDir}` permissions are always set to `700`. It's funny this hasn't bothered anyone up until now.. With these changes, the default allows `750` access to the `${homeDir}` and the `${downloadDir}` so at least by default users in the `transmission` group will be able to access it.

Also, I did some small variables renames I think improve the readability of the service, hope it's OK with you.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc:
* @dsg22 - The author of https://github.com/NixOS/nixpkgs/commit/077934e1928f7cbfa7f4391f960dce3807515c5e .
* @coreyoconnor - you seem to be the maintainer of this module according to the test file.
* @Lassulus - Since it seems you merged @dsg22's PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76552
base-commit: 645d99ecc3994726f50ffefddccd429c6d3d0f05
