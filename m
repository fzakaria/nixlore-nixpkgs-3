From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/elk.nix: fix issue in the elasticsearch-curator
Date: Wed, 29 Apr 2020 13:28:16 +0000
Message-ID: <86321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86321
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The elasticsearch-curator was not deleting indices because the indices
had ILM policies associated with them.

Also see: https://github.com/elastic/curator/issues/1490

###### Things done

This is now fixed by configuring the elasticsearch-curator with `allow_ilm_indices: true`.

I tested this on the `release-20.03` branch because the `master` branch fails to build due to a failure in the `python3.7-click-6.7` package:
```
...
patching sources
substitute(): ERROR: file 'src/click/_unicodefun.py' does not exist
builder for '/nix/store/p1dl3hyd4kwibz5l3s4bl8j2f2rhyiar-python3.7-click-6.7.drv' failed with exit code 1
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86321
base-commit: f3ce7c5582c1a71baf133e6e85e8517e162abc50
