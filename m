From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: newly-enabled tests all fail
Date: Sun, 07 Jul 2019 14:25:33 +0000
Message-ID: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tests enabled by @strager in https://github.com/NixOS/nixpkgs/pull/60956 all fail on my system:
```
Ran 418 tests in 11.799s

FAILED (failures=8, errors=409, skipped=4)
```
All of the errors seem to be variations of:
```
test_locked_excl_if_present (testing.functional.test_selection.TestLockedFoldersNoError)
Test no error if excluded locked with --exclude-if-present ... rm: cannot remove 'testfiles/select2/1/1sub1/1sub1sub3': Permission denied
```
### Steps to reproduce

`nix-build --check '<nixpkgs>' -A duplicity`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.8.17-galliumos, GalliumOS, 2.1 (Xenon)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(simon): `"nixpkgs-19.09pre184803.d567c486ca5"`
 - nixpkgs: `/home/simon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64416
