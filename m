From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.assimulo: init at 3.0 [WIP] [Help needed]
Date: Thu, 07 Feb 2019 17:48:57 +0000
Message-ID: <55408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55408
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add Assimulo package: https://jmodelica.org/assimulo/

**EDIT: Ready for review!**

~~This is still work in progress.~~ ~~The build fails at the very end:~~ ~~**EDIT: fixed this error, now tests failing**~~
```
...
removing build/bdist.linux-x86_64/wheel
sortvarnames: failed to compute dependencies because of cyclic dependencies between am, n
sortvarnames: failed to compute dependencies because of cyclic dependencies between am, n
installing
/nix/store/yax21ms90cwr2l4rygd60wfbpfwg5hip-stdenv-linux/setup: line 1307: pushd: dist: No such file or directory
note: keeping build directory '/tmp/nix-build-python3.7-assimulo-3.0.drv-5'
builder for '/nix/store/3jj55c5kdgnsnd4lj4rpmfpkq19gh6cw-python3.7-assimulo-3.0.drv' failed with exit code 1
error: build of '/nix/store/3jj55c5kdgnsnd4lj4rpmfpkq19gh6cw-python3.7-assimulo-3.0.drv' failed
```
~~So apparently `dist` directory is missing for some reason. The build phase doesn't create it as it should, I suppose. Any help would be great!~~

~~Full log: [assimulo.log](https://github.com/NixOS/nixpkgs/files/2842081/assimulo.log)~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55408
base-commit: 0fb3c51be3ca7a45d22a36a411b7d84d074bcbba
