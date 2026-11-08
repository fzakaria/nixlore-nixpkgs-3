From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Sun, 08 Nov 2026 20:40:40 +0000
Message-ID: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108204040.hKd7oP5u6v_VW-cWyapTtU9zoY4Op8n28ElL53eFtqY@z>

Add [Browse](https://github.com/anomalyco/browse) 0.4.0, a CLI/MCP server that controls an existing Chromium-family browser through an extension.

```diff
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
```

[`anomalyco/browse@v0.4.0/rust`](https://github.com/anomalyco/browse/tree/v0.4.0/rust) · [`Cargo.lock`](https://github.com/anomalyco/browse/blob/v0.4.0/rust/Cargo.lock)

The wrapper sets `OPENCODE_BROWSER_AUTO_UPDATE=off` so Nix owns updates. `installCheckPhase` asserts the CLI version and the MCP `initialize` handshake response.

## Platforms

`x86_64-linux`, `aarch64-linux`, `aarch64-darwin`.

## Testing

- `x86_64-linux` · `cargo test --lib --bins` · 484 passed, 0 failed, 1 ignored (`tests::memory_after_big_results`)
- `browse mcp` · `initialize` · `tools/list` · 26 tools (`opencode`)

- Smoke-tested the built binary: `browse --version` prints `0.4.0` and `browse mcp` answers the `initialize` request.
- `OPENCODE_BROWSER_AUTO_UPDATE=off` matches the values the binary accepts (`on`/`notify`/`off`), so the self-updater stays off.
- `nixfmt --check` and `nixpkgs-vet` pass locally on the current head.
- End-to-end browser extension pairing: not tested (requires a graphical session).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (`Assisted-by:` trailers on commits).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

**AI assistance:** The package and PR description were drafted with ChatGPT (GPT-6); review fixes, the Rust-binary rework and local build testing were done with GLM (Z.ai); the 0.1.5 update was done with DeepSeek V4.1 Flash (OpenCode). Commits carry `Assisted-by:` trailers.

**AI assistance (0.4.0)**  
`Assisted-by: Codex (GPT-6.3 Astra)`  
`package.nix` · `nix build` · `nixpkgs-vet` · MCP tests · PR title and description

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585097
base-commit: 51029c6dd963c3a824d770ccc799c4f6f894730b
