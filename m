From: "np" <np@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.trezor-agent: modernize and fix packaging
Date: Mon, 06 Jul 2026 07:36:59 +0000
Message-ID: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073659.pLzAsdgLYv-u00gGuIP51tpphToJ1i09aZsCx7fcWvc@z>

## Summary

The 0.13.0 bump originally in this PR has since landed on master via #554025, so this is now a packaging cleanup only.

- Fetch from GitHub instead of PyPI, and add an `updateScript`
- Use `pyproject = true` with `build-system`/`dependencies`
- Remove unused dependencies (including `pinentry` and its callsite override, as pinentry is handled in `libagent`) and the obsolete `postPatch`
- Add `keyrings-alt` for headless keyring backends (prevents `NoKeyringError` in minimal environments)
- Fix `pythonImportsCheck` to `trezor_agent` (was `libagent`)
- Fix license to `lgpl3Only` (matches upstream)
- Update description to reflect GPG/age support

Supersedes #499028 — builds on @amozeo's work, whose commit is kept here.

pbsds edit: closes https://github.com/NixOS/nixpkgs/pull/499028

## Note on `ecdsa`

`ecdsa` is marked insecure (CVE-2024-23342) and is pulled in through `libagent`, so `trezor-agent` does not evaluate without permitting it. This is already the case on master and is not changed by this PR.

## Test plan

- [x] Build `python3Packages.trezor-agent` and `trezor-agent` on x86_64-linux, with `python3.14-ecdsa-0.19.2` permitted
- [x] `trezor-agent`, `trezor-gpg-agent` and `age-plugin-trezor` run with `--help`
- [ ] Verify SSH agent functionality with a Trezor device
- [ ] Verify GPG agent functionality

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01NeFHfieyJDRjqSXWZmYZ4m

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538899
base-commit: d1500c6f1c515db171197cc41d204d4b8a957cc1
