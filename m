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
Message-ID: <20261217215821.BW63AcEELNyvjTAspnRVHEJ8aKREYPJ8QVv2XCb9G5o@z>

The `/bin` -> `usr/bin` symlink migration added in 16b55d8d is not idempotent. If the old `/bin` directory contained anything besides `sh` (e.g. a leftover from a `binbash` snippet), `rmdir /.bin.tmp` fails after the `mv --exchange` and leaves `/.bin.tmp` as a real directory. Every subsequent activation then fails with:

```
mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
Activation script snippet 'binsh' failed (1)
```

because `ln -sfn` cannot replace a directory and the else-branch `mv` refuses to overwrite a non-directory with a directory. This bricks `switch-to-configuration` for every later generation.

Fix: remove a stale `/.bin.tmp` before creating the symlink, and use `rm -rf` instead of `rm -f sh && rmdir` after the exchange so extra entries in the old `/bin` cannot wedge the system.

The `systemd-no-tainted` VM test is extended to cover: migration of a `/bin` directory with extra entries, recovery from a stale `/.bin.tmp` directory, and repeated activation.

Fixes: #603826

## Type of change

- [x] Bug fix

## Tested

- [x] NixOS VM test (`nixos/tests/systemd-no-tainted.nix`) extended with the wedge scenarios
- [x] Manual sandbox repro of all activation states (dir with only sh / dir with extra entries / stale tmp dir / missing /bin / repeated activation) — all pass with the fix, the old code reproduces the exact error from the issue

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603960
base-commit: 7647e668f16324552a57e5a9591baaf086a4c42f
