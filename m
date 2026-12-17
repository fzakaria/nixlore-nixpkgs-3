From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coq.rocqPackages.serapi.src: fix the eval
Date: Thu, 17 Dec 2026 22:20:11 +0000
Message-ID: <603970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603970
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217222011.KX8zReZ97DW5hXVFnoL3TDwsICCphYMvtCDw_E3PRL4@z>

Without the change the eval fails irrecoverably as:
```
$ nix build -f. coq.rocqPackages.serapi.src
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/rocq-modules/serapi/default.nix:115:15:
          114|       {
          115|         src = fetchzip {
             |               ^
          116|           url = "https://github.com/ejgallego/coq-serapi/releases/download/${version}/coq-serapi-${

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:872:11:
          871|         transformDrv (
          872|           constructDrv (
             |           ^
          873|             final:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'broken' missing
```
After the change the error is the usual catchable exception:
```
$ nix build -f. coq.rocqPackages.serapi.src
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/rocq-modules/serapi/default.nix:115:15:
          114|       {
          115|         src = fetchzip {
             |               ^
          116|           url = "https://github.com/ejgallego/coq-serapi/releases/download/${version}/coq-serapi-${

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:872:11:
          871|         transformDrv (
          872|           constructDrv (
             |           ^
          873|             final:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: unhandled 'broken' version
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603970
base-commit: 90835ff4ff75a5b17e5b58be4b9348c9e7275194
