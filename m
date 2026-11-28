From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.12
Date: Sat, 28 Nov 2026 09:02:57 +0000
Message-ID: <594509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128090257.BjWAAbZ9r9023fnzU1P8v7wnQORTueSKiluCncGrEeU@z>

Bisq 1.10.11 replaced netlayer with its own Tor library and now runs the Tor of its bundle inside the sandy sandbox (Landlock on Linux). The bundle changed too: tor no longer sits in tor-binary-linux64-*.jar as native/linux/x64/ tor.tar.xz, but in tor.zip inside the jar of the Tor library (tor-1.0.1.jar in this release), next to its libevent and OpenSSL. The sandbox lets Tor read only its own directory, its data directory and its ELF interpreter, whose store path sandy grants from its minimal system set.

The old approach of replacing the bundled tor with Nixpkgs' tor therefore no longer works: tor in the store needs libraries from the store, which the sandbox hides, and its interpreter is a store path too.

Instead, keep the Tor of the bundle, which is the binary Bisq's specification calls for and the one covered by the signed .deb that this package verifies, and add what upstream expects from the distribution (docs/specifications/network/tor-startup.md): glibc and zlib. The programs of the bundle get the store's glibc as their interpreter, and the libraries they need are copied into the bundle, where tor's LD_LIBRARY_PATH already points and where the sandbox lets Tor read them. The copies sit in a compressed archive, so the store paths are also listed in
$out/share/bisq1/bundled-tor-libs to keep them in the package's closure. The system's tor is no longer a runtime dependency; util-linux provides setsid, with which the Tor library starts Tor in a session of its own.

The build does not enumerate what the bundle layout decides, so that a release which bumps the Tor library or adds a pluggable transport needs no packaging change, and a change of the bundle layout fails the build instead of a bridge at runtime. The buildPhase patches every jar named tor-<version>.jar which carries the tor.zip resource (the classpath order of lib/app/* is unspecified), patches the interpreter of every dynamically linked program of the bundle, and verifies that each of them loads with the bundle directory as its only library search path, which is what the sandbox provides.

The repacked archives are byte-reproducible: their entries carry normalised timestamps and a sorted order, and the desktop icons keep the build time out of their metadata.

Verified: two realizations of the derivation hash identically, and the Tor from the result bootstraps to 100% under the unmodified sandy policy of the bundle (linux.toml: filesystem.view = "policy", no access to the store beyond the interpreter), both with the sandbox's own private network and egress broker, and with host networking.

Finally, I ran the desktop application myself and verified that it works.

Assisted-by: GLM 5.3 Flash and DeepSeek 4.1 Flash on Neuralwatt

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
GitHub: https://github.com/NixOS/nixpkgs/pull/594509
base-commit: 17d9b6513af08fe9e29f0a4a23af4ff9dac7d75b
