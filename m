From: "chipshort" <chipshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Mon, 14 Dec 2026 10:00:48 +0000
Message-ID: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260
X-GitHub-Login: chipshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Build MuseScore with `MUSE_MODULE_NETWORK_WEBSOCKET=ON` and add `qt6.qtwebsockets`, so the plugin WebSocket API (`MuseApi.Websocket`) is available, as it is in official MuseScore binaries.

Upstream keeps the module off unless the build requests it:

- `CMakeLists.txt`: `set(QT_ADD_WEBSOCKET OFF)`
- `SetupConfigure.cmake`: `if (MUSE_MODULE_NETWORK_WEBSOCKET) set(QT_ADD_WEBSOCKET ON) endif()`
- `src/framework/network/CMakeLists.txt`: compiles `api/websocketapi.cpp` and links `Qt::WebSockets` only under that define
- `src/framework/network/networkmodule.cpp`: registers `MuseApi.Websocket` only under that define
- `ninja_build.sh` defaults `MUSESCORE_BUILD_WEBSOCKET` to `OFF`
- their release CI (`buildscripts/ci/linux/build.sh`) sets `MUSESCORE_BUILD_WEBSOCKET="ON"` for the published AppImages

nixpkgs calls `cmake` directly, so the module was off, and plugins that use the WebSocket API fail at runtime with `not registered creator for api: MuseApi.Websocket`.

This is not fixed by a version bump: 4.7.8 and current `main` still default it to off.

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

## Verification

Built the package from this branch on x86_64-linux; the result links Qt WebSockets, which the unpatched package does not:

```console
$ ldd $(readlink -f result/libexec/mscore) | grep -i webSocket
	libQt6WebSockets.so.6 => /nix/store/9lbniacdqgamb154azxjpw5xyvq1f77i-qtwebsockets-6.12.1/lib/libQt6WebSockets.so.6

$ ldd $(readlink -f $(command -v mscore)) | grep -i webSocket    # unpatched
# (no output)
```

Runtime check with [mcp-musescore](https://github.com/ghchen99/mcp-musescore), a plugin that bridges an MCP server to MuseScore over WebSocket. Running the plugin in a throwaway MuseScore profile against its local broker:

- patched build: the plugin connects and registers its score, e.g.
  `{"instances":[{"name":"input","title":"Untitled score","numMeasures":8,"nstaves":2,...}],"count":1}`
- unpatched build: every attempt fails with `not registered creator for api: MuseApi.Websocket` and no instance appears

The plugin's own headless test suite passes against the patched binary:
`pytest tests/test_plugin_headless.py tests/test_mscz.py` → `91 passed, 1 xfailed`.

`nixpkgs-review` on the branch (before opening this PR): one package updated and built (`musescore`), no reverse-dependency rebuilds, no failures.

Not tested: aarch64-linux, aarch64-darwin.

## AI assistance disclosure

This change and the local verification above were prepared with an AI coding agent: **OpenCode**, model **DeepSeek V4.1 Flash**. It is recorded in the commit's `Assisted-by:` trailer, as required by the [automation/AI policy].

The verification tooling was also prepared with the agent and run locally: a custom probe plugin that reports `typeof api.websocket` in converter mode, a variant of the mcp-musescore plugin that starts the bridge automatically in a throwaway profile, the project's own broker, and the mcp-musescore test suite against the patched binary. The submitter has reviewed the diff, the test results and this description, and is responsible for the contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602260
base-commit: 881c887dc294a8a6818e007410615733f3ab035b
