From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Fri, 08 Mar 2019 17:43:46 +0000
Message-ID: <57080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change provides a new builder called `buildGoModule` for building Go packages with [go modules](https://github.com/golang/go/wiki/Modules) support in mind. It does build through two phases:

1. The first phase consists of building the go-modules derivation: `go mod download` will be executed within the source directory to download all of the dependencies, and store them at `$GOPATH/pkg/mod`. After removing the impure directory `$GOPATH/pkg/mod/cache/vcs`, we persist `$GOPATH/pkg/mod` as the $out of this derivation.
2. The second phase consists of building the actual Go module, and this is done by setting `GOPROXY` to point to the download directory within `${go-modules}/cache/download` which instructs Go to skip any network call, and simply use the already-downloaded dependencies.

The benefit of such infrastructure is that we no longer need tools such as dep2nix or vgo2nix to parse the go.mod and go.sum in order to generate Nix dependency file.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date. [Rendered](https://kalbas.it/nixpkgs/pull/57080/doc/#sec-language-go).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- Converted packages
	- [x] Move over `hugo`.
	- [x] Move over `pet`.
	- [x] Move over `jx`.
	- [x] Move over `gotools`.
    - [x] Move over `terminal-parrot`.
    - [x] Move over `todoist`.
    - [x] Move over `hetzner-kube`.
- Create new packages
	- [x] Create `mod`.

---

cc @ehmry @lethalman @fpletz @Mic92 @nlewo
```
nix run -f https://github.com/kalbasit/nur-packages/archive/master.tar.gz nix-verify -c nix-verify -I nixpkgs=`pwd` --keep-going \
	-A jx \
	-A pet \
	-A hugo \
    -A gotools \
    -A terminal-parrot \
    -A todoist \
    -A hetzner-kube \
    -A mod
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57080
base-commit: badca37c51179f7f0aec8faf4b433cbd5ec03812
