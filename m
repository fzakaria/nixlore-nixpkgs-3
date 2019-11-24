From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.azure-cli-{core,telemetry}: remove
Date: Sun, 24 Nov 2019 04:35:47 +0000
Message-ID: <74012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74012
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
thought this would be useful to help with adding `azure-cli` back to nixpkgs, turns out that these packages are in the same repo and really serve no other purpose other than helping in building azure-cli.

Removing azure-cli-core as it is broken due to non-latest versions of azure-mgmt-resource is needed.
Azure-cli-telemetry is being removed as it's only useful to azure-cli, and is built as part of the `azure-cli` package now.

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
```
$ nix-env -f /home/jon/.cache/nix-review/pr-74012/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/74012
$ nix-shell /home/jon/.cache/nix-review/pr-74012/shell.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74012
base-commit: 8254f1a7561eba6dd3c7bde7b9b5f83bc4be1471
