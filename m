From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bindery: init at 1.56.0
Date: Sat, 31 Oct 2026 04:34:03 +0000
Message-ID: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031043403.woQ6023eWdGWdntzfrV3u7nIPKIkCkcMlmjipDf9gqk@z>

Adds `bindery`, an ebook and audiobook manager for Usenet and torrents. It's a Go server with a React web interface embedded in the binary.

The frontend in `web/` is built with `buildNpmPackage` and copied into `internal/webui/dist` before the Go build, following upstream's Makefile. The release tarball only ships `.gitkeep` in that directory, which is ignored. I build `cmd/bindery`; `cmd/telemetry-server` and `cmd/discord-stats` are separate tools. `CGO_ENABLED = 0` matches upstream's release configuration, and the SQLite driver is the pure-Go one, so there's no C toolchain in the build.

The check phase runs the module's Go tests. Six indexer tests are skipped because they validate a URL with a real DNS lookup, which the sandbox can't do. I clear `subPackages` for test discovery so the tests outside `cmd/bindery` still run, and pass the skip pattern through `checkFlags`.

Homepage: <https://github.com/vavallee/bindery>
Changelog: <https://github.com/vavallee/bindery/blob/v1.56.0/CHANGELOG.md>

## Testing
```
$ nix-build -A bindery && ./result/bin/bindery
...
$ nix build .#bindery
...
```
The binary starts and logs `"version":"1.56.0"`. `nix fmt` is clean and the binary is statically linked. 85 Go packages pass.

`__structuredAttrs = true` as nixpkgs-vet requires for new packages, `meta.mainProgram = "bindery"`, and `passthru.updateScript` uses `nix-update-script` against the `v${version}` tag. The built binary contains the SPA and serves it on port 8787.

## Notes for reviewers

Telemetry is off by default. Upstream sends a startup ping and daily pings to `api.getbindery.dev` for release builds. The payload is a random install UUID, the version, OS and architecture, feature counts and error-message counts; no paths, URLs, names or credentials, though the server still sees the client's IP as part of the request. The wrapper sets `BINDERY_TELEMETRY_DISABLED=true` with `--set-default` so users can set it to `false` to opt in. No upstream code is patched for this.

Upstream added `./tests/integration/...` and `./tests/security/...` to its own test gate in v1.52.0, so this expression runs them as well. The grab/import/history integration test doesn't need a skip: its fixture sets `EnabledForBooks` as of v1.52.0, which is what made it fail when it was first written.

Darwin tests need local networking. Tests that start an `httptest.Server` failed in the Darwin sandbox because binding to loopback returned `EPERM`, so the package sets `__darwinAllowLocalNetworking = true`. No test is skipped just for Darwin, and the six indexer tests still fail there because local networking isn't DNS.

`__structuredAttrs` changes how the environment attributes are exposed, so `env.CGO_ENABLED` is set explicitly. The build produces a static binary, and patchelf's "cannot find section '.dynamic'" message is expected for it. `tests/canary` and `tests/upgrade` report `build constraints exclude all Go files` because they sit behind build tags; `buildGoDir` tolerates that and the check phase completes.

## AI disclosure

My LLM and I wrote the packaging based on upstream's release process, and the 1.56.0 update was produced with pi and Qwen3.8-Flash-Next. Afterwards, I proof-read it, and I ran the checks above.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD`
Commit: `dbd5d6a8b4bdadb06757fd528d92dd9eb430720e`

---
### `x86_64-linux`

  ✅ 1 package built:

- bindery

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
  - [ ] [NixOS tests] in `nixos/tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581268
base-commit: 342d50d2b34c0443f01dc9c12048743ba1873f86
