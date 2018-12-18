From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pharo: Simple fix for Iceberg
Date: Tue, 18 Dec 2018 07:43:33 +0000
Message-ID: <52466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Pharo now includes a tool called Iceberg, capable of managing source code repositories from within the Pharo image. For git repositories, it relies upon `libgit2`.
For it to work in NixOS, we need to patch the Pharo elf to provide the path of `libgit2.so` dependency, and also add it to the same folder as the Pharo VM. This is needed because Iceberg assumes it'll be using the `libgit2` bundled by Pharo, which is expected to be in the same folder as the VM itself. Even if `libgit2` dependency is resolved at runtime, Iceberg performs that check and would fail if the file is not where Iceberg expects it to be.

This PR is just adding `libgit2` dependency and copying the `libgit2.so` file to the destination folder.

#52465

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52466
base-commit: dbd0a78e5a3897fe402b63b977db1b2f9a91385b
