From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sara: init at 0.12.1
Date: Tue, 28 Jul 2026 17:27:48 +0000
Message-ID: <546763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546763
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728172748.tANN01hFHMTfJ-Wh5Uksjzlj2tK-XDdDgDa42310a6o@z>

Adds [SARA](https://github.com/cledouarec/sara) (Solution Architecture Requirement for Alignment), a CLI that manages architecture documents and requirements as an interconnected knowledge graph. It uses plain Markdown files with YAML frontmatter as the single source of truth, providing traceability between requirements, design and implementation without a database or a proprietary format.

Homepage: https://embedded-leadership.com/projects/sara/
Changelog: https://github.com/cledouarec/sara/blob/sara-cli-v0.12.1/sara-cli/CHANGELOG.md

Packaging notes:

- Upstream is a Cargo workspace that tags `sara-cli`, `sara-core` and `sara-mcp` separately. This packages the CLI, which provides the `sara` binary (with the MCP server embedded as `sara mcp` through its default `mcp` feature), so `src` follows the `sara-cli-v*` tags and `passthru.updateScript` is constrained with `--version-regex` to avoid picking up `sara-core-v*` / `sara-mcp-v*` tags.
- The CLI integration tests shell out to `git` to build fixture repositories, so `git` is added to `nativeCheckInputs`.
- One unit test (`repository::git::tests::test_is_git_repo`) asserts that the working directory is a git repository. Upstream notes this in a comment (`// This test assumes we're running from within the sara repo`), and it only holds when running from an upstream checkout rather than an unpacked tarball, so it is skipped via `checkFlags`. The remaining 482 tests pass.
- `buildRustPackage` sets `RUST_LOG` to an empty string, which `EnvFilter::try_from_default_env()` accepts as an empty filter and silences the warnings the stderr logging tests assert on, so it is unset in `preCheck`. This mirrors the derivation in upstream's own `flake.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`nixpkgs-review` was run on x86_64-linux and built `sara` successfully. Being a new package, it has no reverse dependencies.

Beyond `--version` and `--help`, basic functionality was exercised end to end in a scratch git repository: `sara init swreq` generated valid frontmatter with an auto-assigned ID, `sara check` parsed the documents and reported the resulting graph, `sara schema` exported the active model, and `sara mcp` answered an MCP `initialize` request over stdio.

Upstream CI builds and tests on Linux, macOS and Windows, and the dependency tree is pure Rust with no platform-specific native dependencies, so `meta.platforms` is set to `unix`. Only x86_64-linux was tested locally; feedback from ofborg on darwin is welcome.

Automation disclosure, per the [automation/AI policy]: Claude Code (Opus 5) was used to research upstream packaging details and draft the package definition, this pull request summary, and the commit messages. All output was reviewed and the build, test suite and binary were verified locally before submission. The commits carry `Assisted-by: Claude Code (Opus 5)` trailers. The subsequent updates of this PR from 0.9.4 to 0.11.2 and from 0.11.2 to 0.12.1 were also prepared with Claude Code (Opus 5.5), and re-verified locally in the same way.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546763
base-commit: d4a237162075e31ab9e9de38d6f2f043d41ff51a
