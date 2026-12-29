From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libinput: fix evaluation on BSD
Date: Tue, 29 Dec 2026 16:26:27 +0000
Message-ID: <608997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608997
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162627.2azQFdKTjF-1H-wiMHTnULk2h-JIXo6S3LGsA9UtDgo@z>

lib.mesonOption asserts the arguments to be strings, hence throws when encountering the package rather than the String.

# Reproduction
```bash
$ git fetch https://github.com/LucasFA/nixpkgs fix/libinput
```
Before and after this PR:
```nix
$ git checkout FETCH_HEAD~1
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-instantiate -A pkgsCross.x86_64-freebsd.libinput
       error: assertion '(isString value)' failed
       at …/nixpkgs/lib/strings.nix:2320:5:
         2319|     assert (isString feature);
         2320|     assert (isString value);
             |     ^
         2321|     "-D${feature}=${value}";
```
```bash
$ git checkout FETCH_HEAD
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-instantiate -A pkgsCross.x86_64-freebsd.libinput
/nix/store/x8hvcpsnvv2fswvq8clsaj8i7il0jars-libinput-x86_64-unknown-freebsd-1.33.1.drv!bin
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: issue was found via Opus 5.6 ([more info](https://github.com/LucasFA/nixpkgs/pull/21)), nix source patch was written by the same model. Prose in this PR was written by me.
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608997
base-commit: 5f94d50ef45272ec58469993d51726cd9f976d7d
