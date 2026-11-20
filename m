From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] foundry: 1.8.6 -> 1.11.0
Date: Fri, 20 Nov 2026 13:16:42 +0000
Message-ID: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120131642.r7_bXAcdHucgtNhh2jtwlw8xrx4tHigxScaaTpBKKKo@z>

Changelog: https://github.com/foundry-rs/foundry/releases/tag/v1.10.0

1.10.0 adds the git dependency `tempo-chainspec`, whose build script looks for `mainnet-network-identity.json` and `testnet-network-identity.json` at the tempo repository root. Cargo vendoring only keeps the crate directory, so the build panicked. The two files are fetched from the pinned tempo revision and copied into the vendored crate in `postPatch`.

`meta.changelog` pointed to a `CHANGELOG.md` that does not exist in foundry; it now points to the release page.

Tested: `nix-build -A foundry` on x86_64-linux, `anvil --version`, `forge --version`, and a running `anvil` answering `eth_chainId` and `eth_blockNumber`.

This PR was prepared with AI assistance (Claude Code); I reviewed the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590855
base-commit: b94c6d1168286df47d8e2e61e9ac6d2ce9d85b50
