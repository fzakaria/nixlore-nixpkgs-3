From: "rezadoz" <rezadoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Tue, 08 Dec 2026 21:17:10 +0000
Message-ID: <599571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208211710.1jm_zPK9VUz3uqNZ5J0cJqNBPL-MglWcQ-KqDd-E-y0@z>

- **maintainers: add rezadoz**
- **tagstudio: init at 9.6.4**

"TagStudio is a photo & file organization application with an underlying tag-based system that focuses on giving freedom and flexibility to the user"

Homepage: https://docs.tagstud.io/ · Source: https://github.com/TagStudioDev/TagStudio

I'm packaging this because there was a request on GH #336390

### Packaging notes
- Based on upstream's own `nix/package/default.nix` (maintained by xarvex) 
- Tests: enabled vs upstream's doCheck = false; 233 pass; `test_generate_preview_data` is skipped because its stored snapshot was written in syrupy 5's format and nixpkgs has syrupy 6
- Runtime tools: ffmpeg + ripgrep on PATH via the wrapper
- Relaxed deps: Pillow / pillow-heif — upstream bumped the pins in 873de7e with no code changes

### AI disclosure
Used Claude (Claude Opus 5.5) to help write the package expression and a template for this PR. I built and tested it myself

cc @xarvex, the package is based on their recipe, and any feedback is welcome

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux ("aarch64-linux: builds, 233 tests pass, runs under QEMU binfmt")
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - ~~[ ] [NixOS tests] in [nixos/tests].~~ n/a`
  - ~~[ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.~~ n/a

  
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599571
base-commit: 1455adddf67584694e26692fd7a87e4c5d779219
