From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exhibitor: fix paths for zookeeper shell scripts
Date: Wed, 14 Nov 2018 13:19:30 +0000
Message-ID: <50348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50348
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Exhibitor wants to change its local file and therefor in preInstall phase all files are copied from /nix/store to /var folder. However since starting zookeeper shell scripts are wrapped by nix (especially zkServer.sh after https://github.com/NixOS/nixpkgs/commit/6e9c7f0ad51a8fd3ce9114fb9eedd2e9284efa85#diff-f80d089d8c5ac8a5901041c8810cb128) exhibitor still starts from the /nix/store, tries to modify files there and fails.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- Tested on NixOS box by running the updated service and validating that it's working as expected
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50348
base-commit: f0f0ec0734c6f57c289c1516d34c9bcd09c976ad
