From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] monosat: Fix Linux build
Date: Wed, 26 Jun 2019 20:23:54 +0000
Message-ID: <63827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The Linux build was broken because the CMake build process for this package builds both static and shared libraries, but the static library dependencies weren't being provided. For some reason this doesn't seem to be a problem for the Darwin build:
Linux: https://hydra.nixos.org/job/nixpkgs/trunk/monosat.x86_64-linux
Darwin: https://hydra.nixos.org/job/nixpkgs/trunk/monosat.x86_64-darwin

The closure size seems large compared to the Darwin build. Is this normal?
`/nix/store/1n2vwa7hc2wr882szg8s4dcajqc46m5b-monosat-09yhym2      511.3M`

~~I'm not sure how to build the accompanying Python package.~~

@copumpkin

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63827
base-commit: 2f6f6a38551f6048c6ba4c63e4aa511edb2b4beb
