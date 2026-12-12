From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llmman: init at 0.1.803, docker-sbx: add llmman support
Date: Sat, 12 Dec 2026 12:47:07 +0000
Message-ID: <601324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601324
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212124707.-2BcaBfckcCr-8fxsl0AAfX3EQiPb_003gfK1iTdx0I@z>

Adds [llmman](https://github.com/llmmanorg/llmman), a tool for running local LLMs and for connecting to a large list of remote LLM providers.
This is used by `docker-sbx` to use local LLMs, and as a way to use other providers.

llmman's build is pretty crazy, as it is a Rust program that statically links a Golang static library and downloads a .png at compile-time.
The version in the Cargo.toml is always 0.1.0 -- they set this based on the latest git tag in CI ([link](https://github.com/llmmanorg/llmman/blob/003db3f686c7076b7f06ec5dcacfef0283b71130/.github/workflows/ci.yml#L228)).
So the nixpkgs build updates the Cargo.toml and Cargo.lock in the preBuild.

It also embeds the git commit hash (`LLMMAN_GIT_DESCRIBE`) -- this can't just be set to the empty string as `build.rs` will shell out to `git describe` unless `LLMMAN_GIT_DESCRIBE` is non-empty. Their releases include the hash so I'm just keeping it updated in the update.sh script.

Closes #600845

Right now the Darwin build of docker-sbx still uses the llmman that is a part of the tarball -- @erics118 let me know if you can test this but it might be a good idea to use the nixpkgs version.
In a related note, I should probably do the same for `mkfs.erofs` and `mkfs.ext4` as there's been bugs in the version `docker-sbx` includes [in the past](https://github.com/docker/sbx-releases/issues/481). That may not work for darwin due to norarization (see https://github.com/docker/sbx-releases/issues/392) but could be worth testing.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601324
base-commit: 05f78ddc7ec45d126237fe72e512efe2ff119860
