From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell.compiler.ghc9103Binary: init
Date: Fri, 25 Dec 2026 13:37:35 +0000
Message-ID: <607219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133735.Kx8tP6Qr9_07aHWRGe8Ajs2KFzlMBlZTkxoAyhgpwQE@z>

Build GHC 9.10, 9.12, 9.14 and HEAD with a 9.10.3 bindist instead of 9.8.4. This avoids the fallback to GHC 9.6 for i686 and paves the way for removal of GHC 9.6.

The `9.10.3-binary.nix` file was copied from `9.8.4-binary.nix`. I added notable non-version-specific changes (removal of dead code) as commits towards `9.8.4-binary.nix` for a better diff.

This PR leaves the bindist for GHC 9.8.4 in place. A follow-up PR could either remove that bindist and build 9.8.4 with GHC 9.4 - or it could keep that bindist and remove all of GHC 9.4 instead (assuming something like #597366 can be considered a replacement for GHC 9.4's ability to cross-compile).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform: (all builds while the branch was still based on `master`)
  - [x] x86_64-linux GHC 9.10
  - [x] x86_64-linux GHC 9.12
  - [x] x86_64-linux GHC 9.14
  - [x] x86_64-linux GHC HEAD
  - [x] aarch64-linux GHC 9.10
  - [x] aarch64-linux GHC 9.12
  - [x] aarch64-linux GHC 9.14
  - [x] aarch64-linux GHC HEAD
  - [x] aarch64-darwin GHC 9.10
  - [x] aarch64-darwin GHC 9.12
  - [x] aarch64-darwin GHC 9.14 
  - [ ] ~~aarch64-darwin GHC HEAD~~ (did not try; IIRC fails to apply darwin patch)
  - [x] i686-linux GHC 9.10
  - [x] i686-linux GHC 9.12
  - [x] i686-linux GHC 9.14
  - [x] i686-linux GHC HEAD
  - [ ] ~~x86_64-linux musl GHC 9.10~~ (fails transitive dependency `sqlite`)
  - [ ] ~~x86_64-linux musl GHC 9.12~~ (fails transitive dependency `sqlite`)
  - [ ] ~~x86_64-linux musl GHC 9.14~~ (fails transitive dependency `sqlite`)
  - [ ] ~~x86_64-linux musl GHC HEAD~~ (fails transitive dependency `sqlite`)
  - [x] aarch64-linux musl GHC 9.10
  - [x] aarch64-linux musl GHC 9.12
  - [x] aarch64-linux musl GHC 9.14
  - [x] aarch64-linux musl GHC HEAD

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607219
base-commit: 39ace2284c09af6e6dbf7a6324b05370247d13df
