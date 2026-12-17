From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freebuff: init at 0.2.39
Date: Thu, 17 Dec 2026 21:21:48 +0000
Message-ID: <603936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603936
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217212148.R1cW5jZgAzVagfHMkK0oEryoStuFQf6zPg5cNQeGmGE@z>

## Description of changes

Disclosure per the Automation/AI policy: this contribution was prepared with LLM assistance (Muse, Muse Spark 1.3; see Assisted-by trailer), reviewed and tested by me on my NixOS machine.


Add `freebuff`, the AI coding agent CLI by Codebuff (Apache-2.0), as a binary package of the upstream release tarball (0.2.39), for x86_64/aarch64 Linux and Darwin.

Notes for reviewers:
- The binary is a Bun standalone executable; broader patchelf processing (autoPatchelfHook/rpath/strip) corrupts its appended payload (the binary degrades to plain `bun`, `--version` prints the Bun version), so on Linux only `patchelf --set-interpreter` is applied. Verified on NixOS x86_64-linux: build, `--version`, shell tool, and code search all work in /etc/nixos.
- The store is read-only, so the embedded ripgrep cannot self-extract next to the binary; the wrapper sets `CODEBUFF_RG_PATH` to nixpkgs ripgrep.
- Hashes are the upstream-published `binaryChecksums` from the npm `freebuff@0.2.39` package.
- Building from source is currently impractical: the public snapshot of the monorepo is missing private workspace packages and the build needs baked-in `NEXT_PUBLIC_*` values. Happy to revisit if upstream publishes a buildable release.
- Known upstream cosmetic bug: `--version` can leave an OSC 11 reply (`11;rgb:...`) on the shell prompt; fix proposed upstream in CodebuffAI/freebuff#1907.
- Adds myself (mbanucu) as maintainer.

#### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- Tested, as applicable:
  - [NixOS tests](https://nixos.org/manual/nixpkgs/stable/#sec-nixos-tests) (in `./nixos/tests`)
    - [ ] n/a
  - [Package tests](https://nixos.org/manual/nixpkgs/stable/#chap-package-tests) (in `./pkgs/by-name/*/tests` or as `passthru.tests`)
    - [x] versionCheckHook passthru
- Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
  - [ ] n/a (new package, no dependents)
- Tested execution of all binary files (usually in `./result/bin/`)
  - [x] `freebuff --version` prints `0.2.39` on NixOS x86_64-linux
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

#### Notify maintainers

cc @MBanucu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603936
base-commit: d38c76db65e5491a657c094c892c61a3402e6a6c
