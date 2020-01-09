From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] azure-cli: 2.0.78 -> 2.0.79
Date: Thu, 09 Jan 2020 17:53:50 +0000
Message-ID: <77382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77382
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes #77184

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

python38Failure is due to aiohttp being broken
```
error: build of '/nix/store/9sa1vbr8g2x52hs7js0gfxnhg7589qv7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77382
1 package failed to build:
python38Packages.azure-mgmt-iotcentral

3 package built:
azure-cli python27Packages.azure-mgmt-iotcentral python37Packages.azure-mgmt-iotcentral
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77382
base-commit: 2603d15a4d2b90f3f1b4c878ad7b010f8dba7af4
