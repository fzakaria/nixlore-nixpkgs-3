From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.checkmanifest: fix build
Date: Sat, 02 Nov 2019 18:18:43 +0000
Message-ID: <72607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken when reviewing #72475

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

original error:
```
builder for '/nix/store/j3xhy6hmv970calgxarhq2xgk52wz8ny-python3.7-check-manifest-0.40.drv' failed with exit code 1; last 10 log lines:
  adding 'check_manifest-0.40.dist-info/top_level.txt'
  adding 'check_manifest-0.40.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsInstallPhase
  installing
  Executing pipInstallPhase
  /build/check-manifest-0.40/dist /build/check-manifest-0.40
  Processing ./check_manifest-0.40-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement toml (from check-manifest==0.40) (from versions: none)
  ERROR: No matching distribution found for toml (from check-manifest==0.40)
cannot build derivation '/nix/store/wkkk69aiby4p53442q4j4hcc91phsvp5-devpi-client-5.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k1dmrw7mkkvc0krc2gws4jsdhnx7k39v-env.drv': 1 dependencies couldn't be built
```
```
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72607
4 package were build:
devpi-client python27Packages.check-manifest python37Packages.check-manifest python38Packages.check-manifest
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72607
base-commit: fc8f3717066a2138f845ded1f375aa11709a2519
