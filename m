From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] forgetful-ai: init at 0.9.0
Date: Thu, 19 Nov 2026 17:31:01 +0000
Message-ID: <590528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590528
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119173101.pgNhS7NQdHiQyNOcHo7DEaIvUuDD2Yr-hgq-IN1WfuI@z>

Adds `forgetful-ai` 0.9.0. It's an MCP server that keeps memory for agents, SQLite or PostgreSQL underneath, with a FastAPI surface. Installs `forgetful-ai` and `forgetful`.

Source is the `v0.9.0` tag. The PyPI sdist for the same release has no `tests/`, so the check phase would be empty.

Homepage: <https://github.com/scottrbk/forgetful>
Changelog: <https://github.com/scottrbk/forgetful/releases/tag/v0.9.0>

## Testing
```
$ nix-build -A forgetful-ai && ./result/bin/forgetful-ai --version
/nix/store/lwpxrc74gin4n0l87z76fs2b7f7qiygl-forgetful-ai-0.9.0
forgetful-ai 0.9.0
```
The check phase runs `tests/integration`: 1875 collected, 1716 pass, 159 deselected against 103 entries in `disabledTests`, nothing skipped.

The expression carries `versionCheckHook` as an install check, so the build fails rather than silently shipping a binary whose `--version` output no longer matches the declared version.

Runtime dep check is clean. Pull the relaxation and it comes back with 23 unsatisfiable pins.

Ran the binary with a scratch `HOME` and `XDG_DATA_HOME`. Saved a memory, got an id back, read it back with every field intact, and search found it through the embedding index rather than lexical matching. Checked that in `vec_memories`.

## Notes for reviewers

0.9.0 adds the ACP session feature and requires `agent-client-protocol`. This branch's package set ships 0.12.1 and upstream pins 1.1.0, the bounds are relaxed rather than vendored, and the session model tests pass against 0.12.1, so the package builds against what nixpkgs has. If you would rather this wait for the dep to be bumped here, say so and I'll hold the version back.

The `mcp` is 1.x inside this derivation only, the rest of the package set is untouched. On current master `mcp` is 2.3.0 and `fastmcp-slim` 3.4.7 is marked broken.

I relaxed the version bounds globally rather than by name. The hook matches the distribution name literally, so relaxing `pydantic` also rewrites `pydantic-settings` and `pydantic-core` into bare `pydantic`. I ran the hook's own expression over sample metadata to confirm that before deciding.

The 103 disabled names are grouped by what they actually do when I turn them back on, network and model fetches, tests that replace PYTHONPATH before spawning a child, and tests that assert upstream's exact pins. Every name was checked to exist in the v0.9.0 tree, the 159 deselected items are 46, 35 and 78 from those three causes, so nothing is being skipped by a stale name that matches no test.

First write downloads ONNX models from HuggingFace into the data dir. Until that happens only the lexical half of search works.

`platforms` is linux only. There's compiled code in the deps (`psycopg2-binary`, `sqlite-vec`, `tiktoken`) and I only built x86_64-linux.

## AI disclosure

My LLM and I wrote the packaging based on the nix flake which was recently contributed upstream, and a second pass verified it, both on opencode-go/deepseek-v4.1-flash and Qwen3.8-Flash-Yamz models were used in the process. Afterwards, I proof-read it, and I ran the checks above.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590528`
Commit: `60b8eacdf34f7e2c5eaa09cc8ce4d3990c24ede0`

---
### `x86_64-linux`

  ✅ 1 package built:

- forgetful-ai

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590528
base-commit: dc6eb5a19163df62e08ae518a251dd1142e55347
