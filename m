From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] canon-cups-ufr2: symlink driver into FHS wrapper instead of copying
Date: Sun, 20 Dec 2026 15:29:00 +0000
Message-ID: <605090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605090
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [last change](https://github.com/NixOS/nixpkgs/pull/562609) to canon-cups-ufr2 increased the closure of the package significantly. This PR brings closure size down a bit again by symlinking instead of copying into the FHS wrapper:
```bash
OLD=/nix/store/qncv17qzzffb2zr0glpjwciv5sd0c1qn-canon-cups-ufr2-6.20 #3a7152ed~1
NOW=/nix/store/8gk0gk8f9sapiga78vximlqnv8vf709c-canon-cups-ufr2-6.20 #27748b90c0
NEW=/nix/store/gzh7fiyj20lapyc6y6ablbca8zva61pl-canon-cups-ufr2-6.20 #5dab1edb14

$ nix path-info -Ssh $OLD $NOW $NEW
/nix/store/qncv17qzzffb2zr0glpjwciv5sd0c1qn-canon-cups-ufr2-6.20	 176.5 MiB	 852.4 MiB
/nix/store/8gk0gk8f9sapiga78vximlqnv8vf709c-canon-cups-ufr2-6.20	 176.2 MiB	   1.3 GiB
/nix/store/gzh7fiyj20lapyc6y6ablbca8zva61pl-canon-cups-ufr2-6.20	 677.1 KiB	   1.1 GiB

$ nix store diff-closures $NOW $NEW
canon-cups-ufr2: -175.5 MiB
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605090
base-commit: 1277d0379845a53027d423a1925801a1f00cbd43
