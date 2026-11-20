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
Message-ID: <20261120131642.xuU8h-HpA3L0GAlgcmyC9U6C0ft92gGzlpGHSwQgYfY@z>

Changelog: https://github.com/foundry-rs/foundry/releases/tag/v1.11.0

1.10.0 added the git dependency `tempo-chainspec`, whose build script looks for `mainnet-network-identity.json` and `testnet-network-identity.json` in its parent folders. Cargo vendoring only keeps the crate directory, so the build panicked. The files are already in the `vendorStaging` checkout, so `postPatch` copies them next to the vendored crates. 1.11.0 requires rustc 1.100, so the package builds with `rustPackages_1_100`.

`meta.changelog` pointed to a `CHANGELOG.md` that does not exist in foundry; it now points to the release page.

Tested: `nix-build -A foundry` on x86_64-linux, `forge --version`, `anvil --version`.

This PR was prepared with AI assistance (Claude Code); I reviewed the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590855
base-commit: b94c6d1168286df47d8e2e61e9ac6d2ce9d85b50
