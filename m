From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support/docker: set default image arch to host arch
Date: Mon, 16 Sep 2019 13:40:35 +0000
Message-ID: <68898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68898
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces hard-coded `amd64` default architecture of docker image expressions in `build-support/docker` with `buildPackages.go.GOARCH`.

###### Motivation for this change

The architecture for which a docker image is being composed or pulled seems like the appropriate default for the architecture of the image itself. For example, if I am cross-compiling a script from `amd64` to `arm64` which refers to a docker image built from `buildImage`, I would expect that image, by default, to be configured for `arm64`.

`buildPackages.go.GOARCH` is an easy way to compute that architecture with the correct terminology.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68898
base-commit: 046ea6d08fce7bdc6360905adafae793310edfc2
