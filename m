From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/changedetection-io: use ghcr.io/browserless/chromium (v2)
Date: Thu, 12 Nov 2026 05:20:36 +0000
Message-ID: <587027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587027
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112052036.xSZWPuF16h0LkHeSetYWgjgkP3sq7pLN74lSULLe1RA@z>

Moves `services.changedetection-io.playwrightSupport` from the browserless 1 image `docker.io/browserless/chrome` to browserless 2, `ghcr.io/browserless/chromium`, and updates the container's environment and `PLAYWRIGHT_DRIVER_URL` to match.

Supersedes #528320. @vacy proposed the image change there. Though that PR has conflicted with master since #561219.

## Why

`docker.io/browserless/chrome:latest` hasn't been rebuilt since 2024-02-16, so `playwrightSupport` runs a Chrome that's about 2.75 years old. Browserless moved its images to ghcr.io with 2.0 ([migration guide](https://github.com/browserless/browserless/blob/bdb757aecbc3d0a74241d787b5e44b6c26d8566d/MIGRATION-2.0.md#other-changes)).

## What changes

- **Image:** `ghcr.io/browserless/chromium`. It's still untagged (`latest`), like before.
- **Connection URL:** `ws://127.0.0.1:${chromePort}/?stealth=1&blockAds=true`.
  - changedetection connects with [`connect_over_cdp(PLAYWRIGHT_DRIVER_URL)`](https://github.com/dgtlmoon/changedetection.io/blob/d466b8bb0ad8c64ceec232809f5ef7683b1fce49/changedetectionio/content_fetchers/playwright.py#L278), and browserless 2 serves its [Chromium CDP route at both `/` and `/chromium`](https://github.com/browserless/browserless/blob/bdb757aecbc3d0a74241d787b5e44b6c26d8566d/src/shared/chromium.ws.ts#L24), so the path stays the same.
  - `stealth=1` still works through browserless 2's [legacy shim](https://github.com/browserless/browserless/blob/bdb757aecbc3d0a74241d787b5e44b6c26d8566d/src/shim.ts#L48), which turns it into `launch={"stealth":true}`.
  - `blockAds=true` is new. Browserless 2 ignores `DEFAULT_BLOCK_ADS`, so ad blocking has to be requested per connection.
  - `--disable-web-security=true` is dropped. Contrary to #528320's premise, it still works in browserless 2: the shim passes any `--flag=value` parameter to Chrome. I'm dropping it to harden the fetcher because it turns off the same-origin policy for every page it opens. changedetection doesn't need it: its scripts run inside the page, it sets `bypass_csp` itself, and upstream's sample `PLAYWRIGHT_DRIVER_URL` doesn't use it.
- **Environment:** following the [warnings, browserless 2 logs at startup](https://github.com/browserless/browserless/blob/bdb757aecbc3d0a74241d787b5e44b6c26d8566d/MIGRATION-2.0.md#docker):
  - `CONNECTION_TIMEOUT` → `TIMEOUT` and `MAX_CONCURRENT_SESSIONS` → `CONCURRENT`, with the same values.
  - Dropped `PREBOOT_CHROME`, `CHROME_REFRESH_TIME`, `DEFAULT_BLOCK_ADS` and `DEFAULT_STEALTH`, which browserless 2 ignores. Stealth stays on through the URL.
  - Dropped `SCREEN_WIDTH`, `SCREEN_HEIGHT` and `SCREEN_DEPTH`. Browserless 2 doesn't read them: it starts Xvfb at a fixed size and passes headless Chrome `--screen-info={1920x1080}` itself. changedetection doesn't set a viewport either.
  - `ENABLE_DEBUGGER=false` stays, since browserless 2 still reads it.
- **Release note:** a 27.05 entry (`rl-2705.section.md`) under Backward Incompatibilities, since 26.11 has shipped. It covers the registry change, the loss of pre-booting (each fetch now launches its browser), and what to check if you override the container's `image` or `environment`.

For context, upstream changedetection.io no longer documents browserless. Its [`docker-compose.yml`](https://github.com/dgtlmoon/changedetection.io/blob/d466b8bb0ad8c64ceec232809f5ef7683b1fce49/docker-compose.yml#L134) recommends `dgtlmoon/sockpuppetbrowser`, and the maintainer said "we dont support browserless" in [dgtlmoon/changedetection.io#2988](https://github.com/dgtlmoon/changedetection.io/issues/2988). Switching to sockpuppetbrowser would be a bigger change to the module, so this PR only keeps the existing browserless setup working on a maintained image.

## NixOS test

#498313 has since merged `nixosTests.changedetection-io`, whose playwright node preloaded a pinned `docker.io/browserless/chrome` image and forced `PREBOOT_CHROME=false`. With this module change the module asks for `ghcr.io/browserless/chromium`, which podman can't pull inside the offline test VM, so this PR now updates the test too: its `pullImage` uses `ghcr.io/browserless/chromium` (amd64 digest `sha256:c843c55eea690d81230eb6369b201ac0f9dd76f6e4558509be42fd62953f945d`), and the `PREBOOT_CHROME` override is gone.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

Testing details:

- `nixosTests.changedetection-io`, as updated here, passes on x86_64-linux after the rebase onto current master: requests (126 s), playwright (507 s) and webdriver (291 s), about 16 minutes in all.
- The playwright subtest also checks the browserless container log. Browserless logs no deprecated or renamed variables, and the connection arrives as `?blockAds=true&launch={"stealth":true}`.
- The module evaluates with `playwrightSupport = true`, and the 27.05 release notes build in the NixOS manual (`nix-build ci -A manual-nixos`).
- The nixpkgs treefmt config passes on all three changed files.

### AI assistance

Claude Code (Claude Opus 5.5) read the browserless 2 sources and the changedetection fetcher, made the module change, wrote the release note and this description, and ran the tests listed above. The commit carries an `Assisted-by:` trailer. I reviewed the diff, the browserless 2 environment handling, and the test logs before submitting. Claude Code also did the rebase onto master: moving the release note to 27.05 and updating the NixOS test for the new image.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587027
base-commit: 131c132909a22ce88b76437a8dc46ca4ff2de87f
