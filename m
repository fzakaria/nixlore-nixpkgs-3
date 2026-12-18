From: "iacapuca" <iacapuca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chaptarr: init at 0.9.1000
Date: Fri, 18 Dec 2026 20:16:52 +0000
Message-ID: <604381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604381
X-GitHub-Login: iacapuca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218201652.dMtDDXwsysf9d_O666nDWXsxYn2KcQpeBOc-49oJL30@z>

# Chaptarr
- Chaptarr is an audiobook and eBook collection manager, a fork of Readarr (https://github.com/Chaptarr/chaptarr, GPL-3.0). 
- Upstream only ships a Docker image, so this packages it from source and adds a NixOS module and test.

Notes on the package:

- Built with `buildDotnetModule` (.NET 10) plus a yarn/webpack frontend
  (`yarnConfigHook`, `fetchYarnDeps`). NuGet dependencies are pinned in
  `deps.json`, generated with the stock `passthru.fetch-deps`.
- `postPatch` moves `src/NuGet.config` to the source root, so `fetch-deps` can
  see the Servarr Azure feeds. Sonarr's package does the same.
- ffmpeg is added to `PATH`, since upstream looks up `ffmpeg`/`ffprobe` there.
- Version 0.9.1000 is the current stable release. Upstream marks 0.9.1001 and
  0.9.1002 as pre-releases. `updateScript` follows GitHub's "latest" release.
- `doCheck = false`: the upstream test suite is large and I have not tried to
  run it here yet.

The module (`services.chaptarr`) follows `services.readarr`. The NixOS test
starts the service in a VM and checks that `/ping` answers.

AI disclosure: the package, module and test were written with the help of
Claude Code (claude-sonnet-5-5). 
I reviewed the code and tested it as listed below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604381
base-commit: 37263c378cb7914a9176fc48ca621c60f53b2ffc
