From: "jaspermayone" <jaspermayone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gh-teacher, gh-student: init at 1.47.0
Date: Wed, 09 Sep 2026 23:05:18 +0000
Message-ID: <561754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754
X-GitHub-Login: jaspermayone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909230518.1FjmeXYrgFk_Iv_eq5mtvCV4UXfry5rSksnB-eV9Hms@z>

Adds the `gh teacher` and `gh student` CLI extensions from [classroom50](https://github.com/foundation50/classroom50), a free and open-source alternative to GitHub Classroom. `gh teacher` is the instructor side, `gh student` the student side.

Not the same thing as the existing `gh-classroom`, which is GitHub's own extension for driving GitHub Classroom. Different project.

The source layout is unusual, so a few notes on the packaging:

The `foundation50/gh-teacher` and `foundation50/gh-student` repos only hold a README, a LICENSE and a release workflow. The code itself lives in the `foundation50/classroom50` monorepo, under `cli/gh-teacher`, `cli/gh-student` and a shared `cli/shared` module, released in `cli-v*` tags. Both packages build from the monorepo with `modRoot` instead of fetching the published binaries.

The monorepo root has a `go.work` that covers both extensions and the shared module. It is only there for local dev, and workspace mode makes `go mod vendor` fail. Each module also has a relative `replace` for the shared module, so `env.GOWORK = "off"` is enough to build either one on its own.

`updateScript` passes `--version-regex=cli-v(.*)`, which skips the `web-v*` tags cut for the web app. `ldflags` match the upstream release workflow, minus the commit and build date, which would not be reproducible. `gh-student`'s accept tests shell out to `git`, so it gets `nativeCheckInputs`; `gh-teacher`'s tests do not.

Also adds me to the maintainer list.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

The upstream Go test suites run during both builds and pass, and both binaries report `v1.47.0`. `nixpkgs-review` results are in the comments: `aarch64-darwin` on this machine, `aarch64-linux` in a `nixos/nix` container. I have no x86_64 hardware here, so those two boxes stay unticked, but ofborg built `x86_64-linux` green.

## Disclosure

Per the automation/AI policy: this was written with Claude Code (`claude-opus-5`), and the commits carry `Assisted-by:` trailers. I read through both package definitions and the maintainer entry, and checked the builds and the binaries myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561754
base-commit: e39bb168ad5f0193849e892a2be43e40e8941b6d
