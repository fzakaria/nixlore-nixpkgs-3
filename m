From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buzz-relay: init at 0.3.0, nixos/buzz-relay: init module
Date: Fri, 16 Oct 2026 15:28:34 +0000
Message-ID: <574877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574877
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016152834.B43EVz00P0Ki-CmJ4MundplMuPSgnMYMJU38V9vJ3_I@z>

Adds the server side of [Buzz](https://github.com/block/buzz), Block's Nostr-based workspace for team chat, git hosting and AI agents: `buzz-relay` (the relay, `buzz-admin`, `buzz-pair-relay` and the web bundles) and the `services.buzz-relay` module.

**Package:**
- Builds the relay release `relay-v0.3.0`. The Buzz monorepo tags relay releases separately from the desktop releases that buzz-cli follows, so the two packages update independently.
- Carries https://github.com/block/buzz/pull/8004 (open) so the health and metrics listeners can bind to `listenAddress` instead of `0.0.0.0`.
- No `cargo test`: the workspace tests need live PostgreSQL, Redis and S3; the tests below cover the binaries.

**Module:** RFC 42 `settings`, a closed relay by default (membership plus a typed owner key), optional local PostgreSQL and Redis (Unix socket), the pairing relay, declarative members, secrets only via `environmentFiles`, hardened units. Listens on `127.0.0.1` for a reverse proxy. The manual chapter has a worked setup and notes on updates and rollbacks.

**Tests:** a two-node VM test (IPv4 and IPv6; on the closed relay, `buzz-cli` creates a channel as a member, sends a message and reads it back, and a non-member key gets `relay_membership_required`) and an offline check of the pairing relay with `nak`. buzz-cli's `passthru.tests` links the VM test:
```
nix-build -A nixosTests.buzz-relay -A buzz-relay.tests.pair-relay
```
Supersedes #569154. Co-maintainers are welcome.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. The NixOS test runs all three on Linux; the `pair-relay` test runs `buzz-pair-relay` on Linux and aarch64-darwin.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (nixpkgs-review-gha run 43739395582 on this head: `buzz-relay` builds on x86_64-linux, aarch64-linux and aarch64-darwin. Run 43742611287: the `pair-relay` test passes on aarch64-linux and aarch64-darwin (full sandbox). The NixOS test and the `pair-relay` test pass on x86_64-linux; GitHub's ARM runners have no KVM for the NixOS test.)
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

*Prepared with Claude Code (claude-opus-5-5, claude-fable-5-1); the commits carry `Assisted-by:` trailers.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574877
base-commit: 42e80bdb073e6a841e528a0dac6fc8817b4ed35f
