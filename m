From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [26.11] haskellPackages: mark broken
Date: Wed, 23 Dec 2026 19:05:33 +0000
Message-ID: <606578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606578
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223190533.7dUyru05VlqfEhff9DxibxZ8Jp-4RBtQgu8X-7uWNiM@z>

These packages have not built successfully ever since the haskell-updates merge right before branch-off. We had hoped for some of these to be fixed during ZHF, but now it's time to eventually mark them as broken. We used to do this before haskell-updates merges.

I manually removed `ghc-lib`, `hooks-exe` and `hls-test-utils` from the list, because they would cause `cabal-add`, `cabal-install` and `haskell-language-server` to be transitively broken, even though this builds fine due to their overlays. I fixed `hooks-exe`, but left `ghc-lib` and `hls-test-utils` as-is.

Some of the packages marked broken here are (supposed to be) maintained. Pinging maintainers to let them know their packages are now marked broken on the `release-26.11` branch. The same applies to unstable / `master` - all these packages fail to build there as well and will be marked as broken as well in a different PR.

- `http-barf` @MangoIV (fixed on `haskell-updates` already)
- `pdftotext`, `ihp*` @mpscholten
- `pinboard-notes-backup` @bdesham (fixed on `haskell-updates` already)
- `taffybar` @rvl 
- `rhine`, `rhine-gloss`, `time-domain` @turion 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606578
base-commit: 66284754a6e963f3a7c97d22321fb9cd5a823d5b
