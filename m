From: "edwintorok" <edwintorok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opam: fix sandboxing in release-19.03
Date: Mon, 15 Apr 2019 21:35:59 +0000
Message-ID: <59640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59640
X-GitHub-Login: edwintorok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick 83e6a1c99667dc7e0839b8b36e213d7e238511d7 from master to release branch.

###### Motivation for this change

opam is working fine on master, but not in the release version 19.03, where it complains that it cannot find `ocamlc` whenever building a package.
opam runs these build commands in a sandbox, and this commit is needed so that the sandbox can see the entire `/nix` tree as RO, otherwise it won't be able to resolve the `ocamlc` symlink from the user's profile.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review rev HEAD -p release-19.03"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59640
base-commit: 6987e52d40762b8cf0ad915bb98cb50bed7ef883
