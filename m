From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] mesh-llmPlugins.{metrics,flash-moe,blackboard,agents}: init
Date: Thu, 05 Nov 2026 10:37:28 +0000
Message-ID: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105103728.JwzOqPx7aIcK63jCv-MEZuDU0DKjJj6m1AF6ebxVkuk@z>

Depends on #583565

Packages `mesh-llmPlugins.metrics` (0.1.1), `mesh-llmPlugins.flash-moe` (0.1.1), `mesh-llmPlugins.blackboard` (0.1.4), and `mesh-llmPlugins.agents` (0.1.1).
Together with #583565, this covers the full public catalog (6 plugins); `powermetrics` isn't in the catalog, so it isn't packaged.

- `flash-moe` needs a separate Flash-MoE server (Metal, macOS), so on Linux it only works with a remote one. Its start test sets a URL because it won't start without one.
- `flash-moe` and `blackboard` depend on `openssl` only on Linux (macOS uses its own TLS).
- Upstream only releases arm64 Linux builds for `capsules` so far, while here all four are built and tested on `aarch64-linux`. The other plugins get arm64 Linux builds with their next release (tracking: Mesh-LLM/agents-plugin#6).
- All four include `updateScript` (`nix-update`) and `meta.changelog`.

Verification:
- `nixpkgs-review` on 6 packages (the 4 new ones plus the 2 from #583565) across `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44912029157
- `mesh-llm.tests.plugins` start test (all 6 plugins reach running) on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44909203534
- Not tested: `x86_64-darwin` (no runner chosen).

Coding was assisted by Antigravity (gemini-2.5-pro) and Claude Code (claude-opus-5-5), with `Assisted-by:` trailers on commits; reviewed, understood, and tested. The PR description is from me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583566
base-commit: 64ce2723f107a6c0230075129191d73e9c8e6399
