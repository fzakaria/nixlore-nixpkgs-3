From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcp-nixos: 3.0.2 -> 3.2.5
Date: Fri, 01 Jan 2027 22:54:26 +0000
Message-ID: <610343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610343
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `mcp-nixos` from `3.0.2` to `3.2.5` now that FastMCP 4 (`#563493`) has merged, and adds `@Malix-Labs` (`lib.maintainers.malix`) as a co-maintainer (per his request — cc @Malix-Labs to confirm).

Supersedes #602602 (thanks @ciferkey for kicking off the update!).

### Highlights (3.0.2 -> 3.2.5)
- Changelog: https://github.com/utensils/mcp-nixos/compare/v3.0.2...v3.2.5
- Migrates to FastMCP 4.x / MCP SDK 2.x (compatible with `fastmcp 4.1.8` on `master`, with bundled SEP-2640 Agent Skills activating automatically once `fastmcp >= 4.2`).
- Adds shared stateless HTTP session with retries, `<rendered-html>` plain-text decoding, trailing-dot browse support, and `unavailable` reporting for failed stats counts.
- Sets `__darwinAllowLocalNetworking = true` so the localhost HTTP tests in `tests/test_http.py` pass in the macOS build sandbox.

## Things done

- [x] Built on platform:
  - [x] `x86_64-linux` (`nix-build -A mcp-nixos`: 516 passed, 3 skipped on `fastmcp 4.1.8`)
  - [ ] `aarch64-linux`
  - [ ] `aarch64-darwin`
- [x] Tested, as applicable:
  - [x] Basic functionality of all binary files (`mcp-nixos` starts cleanly on `FastMCP 4.1.8`, `v3.2.5`).
  - [x] Verified formatting with `nixfmt --check`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md).
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) (AI-assisted).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610343
base-commit: fc8db3a4cce4df80620fa6933a93c777dfff63ad
