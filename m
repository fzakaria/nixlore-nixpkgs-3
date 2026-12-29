From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: remove broken tombPluginSupport option
Date: Tue, 29 Dec 2026 16:01:23 +0000
Message-ID: <608984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608984
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is broken as the extension `passExtensions.tomb` is actually named `passExtensions.pass-tomb`. The option on its own silently did nothing and fails to evaluate with `withExtensions` in the case it is present.

Currently includes a backwards incompatibility note for users who may have had this option set unknowingly.

## Reproduction
From the nixpkgs repo directory,
```
git fetch https://github.com/LucasFA/nixpkgs fix/pass
```
Before this PR:
```nix
$ # git checkout FETCH_HEAD~1 # or have a recent master checkout
$ nix-instantiate --eval -E 'with import ./. { }; (pass.override { tombPluginSupport = true; }).outPath == pass.outPath'
true
$ nix-build -E 'with import ./. { }; (pass.override { tombPluginSupport = true; }).withExtensions (e: [ ])'
…
       error: attribute 'tomb' missing
       at …/nixpkgs/pkgs/by-name/pa/pass/package.nix:68:41:
           67|       )
           68|       ++ lib.optional tombPluginSupport passExtensions.tomb;
             |                                         ^
           69|     in
```
After this PR:
```bash
$ git checkout FETCH_HEAD
$ nix-build -E 'with import ./. { }; pass.withExtensions (e: [ e.pass-tomb ])'
/nix/store/yfgbcs4rrhg0s9pnhn7hncqjpkmrs5d3-pass-env
$ result/bin/pass tomb --help | head -n 2
pass tomb 1.3 - A pass extension that helps to keep the whole tree of
                password encrypted inside a tomb.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: issue was found via Opus 5.6 ([more info](https://github.com/LucasFA/nixpkgs/pull/21)), nix source patch was written by the same model. Release notes PR text were rewritten by me. Prose in this PR was written by me.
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
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608984
base-commit: b12041df55187c4a398f52fab52d1946c971f989
