From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Sun, 15 Nov 2026 04:45:17 +0000
Message-ID: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115044517.ngz_iG0wHK4HqNSTG76N2FSW6xig5JyOsZCVHbD9PCY@z>

(I started working on this a few days ago, but only just had time to polish this up. In the mean time,
https://github.com/NixOS/nixpkgs/pull/587986 appeared, which also upgrades scantpaper, but disables the tests. I went to the effort of making the tests pass, so I thought I'd share the work. There also some other cleanup (dropped dependencies) that I think are worth having.)

scantpaper is moving very fast (seems to be very agentic), and a lot has changed. The big change is gtk3 to gtk4, but there are other various new test dependencies, and some dropped dependencies. I got the full list by reading these diffs in scantpaper:
```console
git diff v3.0.11:README.md v4.0.3:README.md
git diff v3.0.11:pyproject.toml v4.0.3:pyproject.toml
```
Some explanation of the more opaque changes I made:

- There are some new gui-based tests (such as `test_configure_fractional_spinbutton_focus_leave_commits`) that failed because they cannot discover the relevant gsettings schemas. To get these tests passing, I expanded `XDG_DATA_DIRS` with those paths in a `preInstallCheck`. There's precedent for this approach elsewhere in nixpkgs, see [hyprmod](https://github.com/NixOS/nixpkgs/blob/58a4d239dccd46a77c2f17f668cde8abd883a87b/pkgs/by-name/hy/hyprmod/package.nix#L75-L77), however, I think it would be nicer if we could instead use the logic already in `wrapGAppsHook`. I couldn't see a nice way of doing that, though.
- I noticed that `pytest-cov-stub` works now, so i switched to using it. I did have to ignore the newly added `dev/tests/test_check_test_coverage.py` as it fails because we don't provide the `coverage` package. rather than add coverage, I opted to skip the test, per the reasoning from <doc/languages-frameworks/python.section.md>:

  > We only want to test the functionality of a package. In particular, we are not
  > interested in coverage, formatting, and type checking. If pytest fails with
  > `unrecognized arguments: --cov`, add `pytest-cov-stub` to `nativeCheckInputs`
  > rather than `pytest-cov`.

- I added `tomli` as an explicit test dependency, as it's now needed for `test_import_tomli_for_python_310`. We actually previously pulled in tomli through the `pytest-cov` dependency (that's actually [a separate bug](https://github.com/NixOS/nixpkgs/pull/588460)), but we use `pytest-cov-stub` now (see above).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/588469
base-commit: dd2d6b3b9076e827b193f5023e7bc4e792229392
