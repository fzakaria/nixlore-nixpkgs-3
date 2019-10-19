From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beam-modules/hex-snapshot: remove
Date: Sat, 19 Oct 2019 15:46:51 +0000
Message-ID: <71393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71393
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Most of the reasoning is at #70524. Basically the beam package set is a snapshot of hex. It is not maintained and never got traction in the community. To enable to open the place for different implementation for the BEAM ecosystem, this get rid of this design.

- [x] Delete `hex2nix`
- [x] Delete `hex-snapshot`
- [x] Update other packages that uses the snapshot to build to build without

###### Things done

- [ ] Tested using sandboxing
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @gleber @tazjin @ankhers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71393
base-commit: 793637684f584c33e89a9cb0c28ad40e6adce4d6
