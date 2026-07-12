From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zingo-pc: init at 3.1.1-210
Date: Sun, 12 Jul 2026 22:56:00 +0000
Message-ID: <541239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712225600.R2Wx_1hupekwblwbgnuke-dCLfsX4JnBNiJ24Qq97EM@z>

Add [Zingo PC](https://github.com/zingolabs/zingo-pc), a light client zcash wallet. The only light client zcash wallet currently in Nixpkgs is zecwallet-lite, which has been unmaintained for multiple years. So the only way to use Zcash in nixpkgs right now is a "full client" which takes hundreds of GiB of disk space.

Zingo PC is an electron application with a substantial Rust component. I opted to build the Rust component as a separate derivation. One more complication is that one of the Rust crates tries to download a large parameters file at runtime, which I had to move into Nix (see large comment at start of the package.nix). Ultimately this packages the electron app with ASAR.

LLM disclosure: I initially wrote a working version of this by hand, then used an LLM to come up with an independent implementation, and modified my implementation with the good parts of the LLM implementation. A few lines may be copy pasted from the LLM output but I don't consider it significant enough to warrant an Assisted-By in the commit.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541239
base-commit: a65581cc0813c05190a8975145cc153818936123
