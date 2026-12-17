From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/shells-environment: fix binsh activation leaving stale /.bin.tmp directory
Date: Thu, 17 Dec 2026 21:58:21 +0000
Message-ID: <603960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603960
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217215821.hYTFqibX5ADHOlsipdkJUh6lFSAH7y0B4T2OD6GXclw@z>

## Summary

The `/bin` -> `usr/bin` symlink migration added in 16b55d8d is not idempotent. If the old `/bin` directory contained anything besides `sh` (e.g. a leftover from a `binbash` snippet), `rmdir /.bin.tmp` fails after the `mv --exchange` and leaves `/.bin.tmp` as a real directory. Every subsequent activation then fails with:

```
mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
Activation script snippet 'binsh' failed (1)
```

because `ln -sfn` cannot replace a directory and the else-branch `mv` refuses to overwrite a non-directory with a directory. This bricks `switch-to-configuration` for every later generation (NixOS/nixpkgs#603826).

Fix: remove a stale `/.bin.tmp` before creating the symlink, and use `rm -rf` instead of `rm -f sh && rmdir` after the exchange so extra entries in the old `/bin` cannot wedge the system.

The `systemd-no-tainted` VM test is extended to cover: migration of a `/bin` directory with extra entries, recovery from a stale `/.bin.tmp` directory, and repeated activation.

Fixes: #603826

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
  - [x] [NixOS tests] in [nixos/tests]: extended `nixos/tests/systemd-no-tainted.nix` with the wedge scenarios (migration of a `/bin` dir with extra entries, recovery from a stale `/.bin.tmp` directory, repeated activation). Additionally verified the activation snippet against all relevant `/bin` states in a local sandbox repro; the unpatched code reproduces the exact error from #603826.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603960
base-commit: 7647e668f16324552a57e5a9591baaf086a4c42f
