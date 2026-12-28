From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] libiconvReal: make default on Darwin
Date: Mon, 28 Dec 2026 15:13:28 +0000
Message-ID: <608530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608530
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228151328.TQH25tGfaFbB5lKKOrfVlDsICugIkzjtMRMfVTvUIgc@z>

This is another attempt at https://github.com/NixOS/nixpkgs/pull/511070.

We are currently on the macOS 26.4 source release of libiconv. The latest available source release is 26.5, but the latest macOS release is 27.3. There have been five releases (26.6, 26.7, 27.0, 27.2, and 27.3) without any source updates. The purpose of this PR is to switch to a maintained implementation of libiconv with patches for compatibility.

I also want to respond to @emilazy’s concerns in https://github.com/NixOS/nixpkgs/pull/511070#pullrequestreview-4177157784, summarized as follows:

* We try to provide a build environment as close to upstream as possible. There are some divergences (e.g., using upstream LLVM, newer source releases, etc), but we try to minimize them because divergence has caused pain; and
* GNU libiconv is not bug compatible with Apple’s libiconv. This could be a source of divergence-based pain.

My position now is: If there are vulnerabilities found in libiconv in the future, and Apple is not providing timely source releases (if they do at all), we could be put in a position of having to fix libiconv ourselves. I do not want to have to do that. I would prefer to rely on a functionally maintained upstream that we can build from source.

Additionally, I consider bug-compatibility an anti-feature. Postel’s Law is a bad idea. It leads to ossification and makes interoperability more difficult. Additionally, even Apple doesn’t do that since libiconv updates tend to be bug fix releases.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608530
base-commit: 65af2a4bf46ed21929d5011e757f0adfe22f4d67
