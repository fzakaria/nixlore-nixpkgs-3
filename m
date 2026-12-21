From: "happy-dude" <happy-dude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libyaml: 0.2.6 -> 0.2.7
Date: Mon, 21 Dec 2026 23:03:14 +0000
Message-ID: <605751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605751
X-GitHub-Login: happy-dude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**AI disclosure -- oh-my-pi (`gemini-4-neon:high`) assisted with investigation, testing, and packaging (see `Assisted-by:` trailers).**

`libyaml` 0.2.6 bumped `YAML_AGE` from 0 to 1 while leaving `YAML_CURRENT` at 2, dropping the shared library SONAME from `libyaml-0.so.2` to `libyaml-0.so.1` (yaml/libyaml#374):

```
$ ls ./result/lib
libyaml-0.so.1  libyaml-0.so.1.1.10  libyaml.la  libyaml.so
```

0.2.7 restores `libyaml-0.so.2` (yaml/libyaml#375):

```
$ ls ./result/lib
libyaml-0.so.2  libyaml-0.so.2.0.11  libyaml.la  libyaml.so
$ readelf -d ./result/lib/libyaml-0.so.2 | grep SONAME
 0x000000000000000e (SONAME)             Library soname: [libyaml-0.so.2]
```

Since 0.2.6 was backported to `staging-26.11` (#591201) and `staging-26.05` (#591200), please add the `backport staging-26.11` and `backport staging-26.05` labels so `@nixpkgs-ci` opens both backport PRs on merge.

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605751
base-commit: 0868469ec09572bccfab0b187518db35d881f239
