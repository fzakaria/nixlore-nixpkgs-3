From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 15 May 2020 18:05:12 +0000
Message-ID: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We don't want to keep a manual list of agda packages. This already exists in the form of https://github.com/agda/package-index/, and should be reused as far as automatically possible

This is work in progress. Further things to be done:

* [ ] Find a good way to select the best revisions for each library. Either we fix a rev here in nixpkgs, or there has to be an automatic way to get the newest recorded revision from `package-index`.
* [ ] Try to build all libraries and mark
* [ ] Metadata
  * [ ] Add myself (and @alexarice ?) as maintainers for each package
  * [ ] Descriptions and URL
* [ ] Overwrite mechanisms per library
  * [ ] Choose a different rev
  * [ ] add more maintainers
  * [ ] dependencies (those that cannot easily be parsed)
  * [ ] Custom files or build phases

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@alexarice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87903
base-commit: 99efa7c85c8835127c1c65d69665f74f5aaf1a03
