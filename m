From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bash: make startup guards nounset-safe
Date: Fri, 04 Sep 2026 23:12:37 +0000
Message-ID: <560032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560032
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260904231237.5A5U0Vtr5Ty5ljyFizPQb0ib5sUzWO5t9Q7nucpX-nI@z>

With `set -u`, sourcing the generated profile, bashrc or bash_logout can fail on unset one-shot markers, opt-out variables or prompt variables. Use empty defaults for these optional variables, preserving the existing tests when they are set.

Validated the generated shell code on x86_64-linux against the parent commit: reproduced the unset-variable failures and checked profile initialization, bashrc's profile fallback, logout, and prompt initialization with `TERM`/`INSIDE_EMACS` absent and with `TERM=dumb`. The candidate passes these cases. Official treefmt and `git diff --check` passed; no full NixOS system build or VM test was run.

This change covers the guards in `bash.nix`; it does not establish complete nounset compatibility for shell initialization. In particular, enabled bash completion still fails if `NIX_PROFILES` is unset in `bash-completion.nix`.

Implementation and validation were assisted by OpenAI Codex (gpt-5.6-sol and gpt-5.6-luna), including the generated-shell regression harness. This PR description was also prepared with OpenAI Codex.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560032
base-commit: 6a11d0bb46ea07afb6bbf5a9a8897eb00f1645bb
