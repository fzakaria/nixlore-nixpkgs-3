From: "Joon515" <Joon515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deepseek-harness: add CUA runtime library path to native SDK
Date: Sun, 27 Dec 2026 11:41:08 +0000
Message-ID: <608013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608013
X-GitHub-Login: Joon515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `libX11`, `libXi` and `libxkbcommon` to the `DT_RUNPATH` of the Cua Driver native SDK (`libcua_driver_sdk.so`) bundled in `deepseek-harness`, so the experimental `cua-driver-native` computer-use provider can load on Linux without an external `LD_LIBRARY_PATH`.
- Does not change the default profile or add a runtime dependency for users who do not enable that provider.

## Things done

- [x] `nix-instantiate --parse` on the modified `package.nix`
- [x] `nix-build` evaluation of the patched derivation to a `.drv`
- [ ] Full local `nix-build` of `deepseek-harness` was not completed in this environment (the cached 3.6 GiB pnpm dependency tree fetch was too slow); nixpkgs CI should exercise the build and `passthru.tests`.
- [x] Out-of-tree probe: the patched 0.28.0 `libcua_driver_sdk.so` loads with `LD_LIBRARY_PATH` unset and lists its 59 tools.

## Notes

- `cua-driver` 0.87.0 itself is still only in the experimental table for the nixpkgs package; this change is the prerequisite that lets the shipped 0.28.0 native provider load when a profile enables it.

AI-assistance disclosure: this draft was prepared with DeepSeek Harness (model `deepseek-v4.1-flash`); the commit carries an `Assisted-by:` trailer. It is a draft and is not ready for review or merge until @Joon515 has reviewed the diff and this description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608013
base-commit: d90fc276645ee06f152c8c8feaabf23bfce08201
