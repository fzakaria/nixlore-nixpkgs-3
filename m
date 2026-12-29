From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fx-cast-bridge: unpin nodejs, modernize
Date: Tue, 29 Dec 2026 17:14:37 +0000
Message-ID: <609022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609022
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big cleanup of this package. Fixes in no real order:

* unpin nodejs from 22, Tracking: #581880
* `rec` -> `finalAttrs`
* Allow using `npmInstallHook` instead of an overcomplicated `installPhase`, by way of a custom patch that adds a few things to the package's `package.json` and one fix to
`package-lock.json`(tiny-typed-emitter was in `devDependencies`, needed to be moved to standard `dependencies` as it's used at runtime
* Ensure we rebuild the `dns_sd` node-gyp module, and use `node-gyp` from nixpkgs instead of pulling in python explicitly, as that's a bit cleaner
* Adds support for aarch64-darwin and aarch64-linux, builds fine on darwin but I don't have access to an arm64 linux machine to build/test on. I have not tested the darwin binary but it builds against system `dns_sd.h` so I assume it works, testers welcome though. Upstream's latest commit as of writing is adding aarch64-linux support which is why I added it.
* tested on x86_64-linux and works fine, including device discovery which was the main worry since that's a native module and thus more prone to breakage.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609022
base-commit: 41569195fdf8c41e6620968f5df4b965c9b92e51
