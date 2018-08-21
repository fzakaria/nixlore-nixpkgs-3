From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: Change the virtualbox tests to not build the unfree tests by default
Date: Tue, 21 Aug 2018 02:24:41 +0000
Message-ID: <45415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45415
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR changes the VirtualBox tests not to build the unfree tests by default.

The problem was that cache.nixos.org was running the tests, which caused the VirtualBox Oracle Extension Pack to be downloaded and cached.  cache.nixos.org was then serving the Extension Pack to people when they tried to download it.

However, the license for the Extension Pack explicitly states that it cannot be served by third parties.

This PR changes the code for the VirtualBox test to not build and run the unfree tests by default.  This causes cache.nixos.org to not build and cache the Extension Pack.

The VirtualBox tests can be run like the following:
```sh
$ cd nixos/tests
$ nix-build virtualbox.nix
```
This will only build and run the normal tests.

In order to build and run the unfree test, you must use the following command:
```sh
$ nix-build virtualbox.nix -A enable-extension-pack --arg enableUnfree true
```
If you try to run the `enable-extension-pack` test without setting the `enableUnfree` argument to `true`, you will get the following error:
```sh
$ nix-build virtualbox.nix -A enable-extension-pack
error: attribute 'enable-extension-pack' in selection path 'enable-extension-pack' not found
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45415
base-commit: 4826f9b828a751ce18316f8341cf1f2a38f1aea7
