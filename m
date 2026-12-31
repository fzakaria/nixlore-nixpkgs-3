From: "CraigWatt" <CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dvdnavtex: init at 0.4.0
Date: Thu, 31 Dec 2026 20:09:58 +0000
Message-ID: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231200958.SkmsWN4v8hVIdtq8ODTrObwP5zsTklzNOZchSDrHTvc@z>

Hi everyone,

I'm the original author and maintainer of dvdnavtex.

I originally wrote this little utility back in 2024 after encountering a scenario where I had a DVD containing a number of individual recordings that had effectively been combined during the DVD authoring process.

I essentially had to work backwards using the information available within the IFO files to establish where each of the original recordings started and ended within the VOB files.

This led me to develop dvdnavtex, a lightweight command-line utility written in C using libdvdread, which allows individual DVD titles to be extracted without re-encoding the original content.

I figured if I'd encountered this particular problem, there was a reasonable chance someone else had too, so I decided to make it open source.

I'd love to make dvdnavtex more readily available to the Nix community and I'm happy to maintain the package going forward.

Thanks for taking the time to review my submission!

Craig

- [Project homepage](https://github.com/CraigWatt/dvdnavtex)
- [v0.4.0 release](https://github.com/CraigWatt/dvdnavtex/releases/tag/v0.4.0)
- [Changelog](https://github.com/CraigWatt/dvdnavtex/blob/v0.4.0/CHANGELOG.md)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (Docker, emulated)
  - [x] aarch64-linux (Docker, native ARM64)
  - [x] aarch64-darwin ([GitHub Actions build](https://github.com/CraigWatt/dvdnavtex/actions/runs/53027381820/job/164201743637#step:5:1))
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. ([CLI and manual verification](https://github.com/CraigWatt/dvdnavtex/actions/runs/53027381820/job/164201743637#step:6:1))
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Results below.
  - [x] [Package tests] at `passthru.tests`. ([Test implementation](https://github.com/CraigWatt/nixpkgs/blob/2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a/pkgs/by-name/dv/dvdnavtex/test.nix) · [Successful execution](https://github.com/CraigWatt/dvdnavtex/actions/runs/53027381820/job/164201743637#step:7:1))
  - [ ] [NixOS tests] in [nixos/tests]. (I don't think this is applicable as dvdnavtex has no particular OS integration requirements.)
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. ([Maintainer validation](https://github.com/NixOS/nixpkgs/blob/0ad3a54d380d70f65a82542cdafbb92c1ac900c1/lib/tests/maintainers.nix))

## Additional testing

| Test | x86_64-linux | aarch64-linux | aarch64-darwin |
|---|---|---|---|
| Package build | ✅ | ✅ | ✅ |
| CLI and version verification | ✅ | ✅ | ✅ |
| Manual page installation | ✅ | ✅ | ✅ |
| Invalid input handling | ✅ | ✅ | ✅ |
| Byte-for-byte VOB extraction | ✅ | ✅ | ✅ |
| Navigation packet detection | ✅ | ✅ | ✅ |
| Existing output preservation | ✅ | ✅ | ✅ |
| passthru.tests.extraction | ✅ | ✅ | ✅ |

### Test references

- [Package definition](https://github.com/CraigWatt/nixpkgs/blob/2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a/pkgs/by-name/dv/dvdnavtex/package.nix)
- [Installation checks](https://github.com/CraigWatt/nixpkgs/blob/2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a/pkgs/by-name/dv/dvdnavtex/package.nix#L31-L44)
- [Nix extraction test](https://github.com/CraigWatt/nixpkgs/blob/2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a/pkgs/by-name/dv/dvdnavtex/test.nix)
- [Upstream integration test](https://github.com/CraigWatt/dvdnavtex/blob/v0.4.0/tests/integration.sh)
- [Byte-for-byte comparison and failure handling](https://github.com/CraigWatt/dvdnavtex/blob/v0.4.0/tests/integration.sh#L31-L41)
- [Complete Apple Silicon verification run](https://github.com/CraigWatt/dvdnavtex/actions/runs/53027381820)

### nixpkgs-review results

View local nixpkgs-review results
Commit: `2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a`

#### x86_64-linux

✅ 1 package built:
- dvdnavtex

✅ 1 test built:
- dvdnavtex.tests.extraction

#### aarch64-linux

✅ 1 package built:
- dvdnavtex

✅ 1 test built:
- dvdnavtex.tests.extraction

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609935
base-commit: 2df4d48d693f7c58fc56ea89c1c0948609a67d49
