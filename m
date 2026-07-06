From: "np" <np@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.libagent: 0.16.1 -> 0.16.2, python3Packages.trezor-agent: modernize
Date: Mon, 06 Jul 2026 07:36:59 +0000
Message-ID: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073659.foxeLZrcTNHlYAIFDIDO1oEqQcocYMeKj2rZrF1hyMo@z>

## Summary

The trezor-agent 0.13.0 bump originally in this PR has since landed on master via #554025. What remains is a libagent update and a packaging cleanup.

**libagent: 0.16.1 -> 0.16.2**

- Drops the `ecdsa` dependency, which is marked insecure (CVE-2024-23342), so `trezor-agent` builds again without permitting it
- `onlykey-agent` uses a fork of libagent that still needs `ecdsa`, so it is now added there explicitly (it still has to be permitted, as on master)

**trezor-agent**

- Fetch from GitHub instead of PyPI, and add an `updateScript`
- Use `pyproject = true` with `build-system`/`dependencies`
- Remove unused dependencies (including `pinentry` and its callsite override, as pinentry is handled in `libagent`) and the obsolete `postPatch`
- Fix `pythonImportsCheck` to `trezor_agent` (was `libagent`)
- Fix license to `lgpl3Only` (matches upstream)
- Update description to reflect GPG/age support
- Add vojczejk as maintainer, following their offer in the comments (to be confirmed by them)

Supersedes #499028 — builds on @amozeo's work, whose commit is kept here.

pbsds edit: closes https://github.com/NixOS/nixpkgs/pull/499028

## Test plan

- [x] Build `python3Packages.libagent` (with its tests), `python3Packages.trezor-agent` and `trezor-agent` on x86_64-linux, without permitting insecure packages
- [x] Build `onlykey-agent` on x86_64-linux, with `python3.14-ecdsa-0.19.2` permitted
- [x] SSH agent: pairing and signing with a Trezor Safe 7 over USB (tested before `keyrings-alt` was dropped from this PR)
- [x] Verify GPG agent functionality

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01NeFHfhm6NVcGqr4U6Yw6iv

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538899
base-commit: d1500c6f1c515db171197cc41d204d4b8a957cc1
