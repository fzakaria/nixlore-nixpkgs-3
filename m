From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codexbar: add Linux support, 0.76.0 -> 0.87.0
Date: Sun, 01 Nov 2026 00:44:52 +0000
Message-ID: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101004452.UEMga7jfH6ngo3a06vB_2WLK7NUD3riLOqy53qz1p5M@z>

Adds Linux support to `codexbar` and updates it to 0.87.0. Following the suggestion in #525686, the Linux CLI is part of the existing package rather than a separate `codexbar-cli`.

Changelog: https://github.com/steipete/CodexBar/blob/v0.87.0/CHANGELOG.md

On Linux the CLI is built from source with SwiftPM. macOS still uses the upstream app archive, and the first commit leaves the Darwin derivation unchanged. A few Linux-specific details:

- Sparkle is dropped from the Linux manifest, since it's a prebuilt macOS-only binary target SwiftPM would try to download.
- SweetCookieKit's checkout is made writable, because SwiftPM copies its resources with their read-only permissions.
- The resource bundle and `VERSION` are installed next to the executable, where the CLI looks for them.

The update script handles the version, the source and SwiftPM dependency hashes, and the Darwin archive hash. The second commit was generated with it.

@Br1ght0ne @kinnrai: I would be happy to add myself as a maintainer for the Linux side if needed.

Tested on x86_64-linux: the build, version and resource checks pass, and I've been using it locally with real provider data. aarch64-linux only evaluates, and I haven't run the macOS build.

Prepared with LLM assistance (Pi-Bolt); the commits carry `Assisted-by:` trailers.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581605
base-commit: 64ce2723f107a6c0230075129191d73e9c8e6399
