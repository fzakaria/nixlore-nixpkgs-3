From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] backlog-md: init at 2.0.0
Date: Sat, 19 Dec 2026 17:55:39 +0000
Message-ID: <604743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604743
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219175539.C6Gi-lQPQ0u3OK57rGsneWRiEkrjW5PPf0mM8CfO86E@z>

## Description of changes

Adds [Backlog.md](https://github.com/MrLesk/Backlog.md) 2.0.0, a Markdown-native task management CLI with TUI and local web UI.

Upstream ships the CLI as a prebuilt single-file Bun executable in platform-specific npm packages (`backlog.md-linux-x64`, `backlog.md-linux-arm64`); the generic `backlog.md` package is only a Node launcher. The derivation installs the platform binary for `x86_64-linux` and `aarch64-linux` and uses `autoPatchelfHook` with `glibc`; the binary links only glibc.

It is packaged as `binaryNativeCode` because upstream builds the standalone executable with Bun 1.5.0 and `bun2nix` (Nixpkgs currently ships bun 1.4.5). The binary embeds the frontend assets and requires no runtime dependencies beyond glibc.

## Things done

- Built on `x86_64-linux`
- Tested on `x86_64-linux`:
  - `versionCheckHook`: `backlog --version` prints `2.0.0`
  - Smoke-tested `backlog task create` and `backlog task list --ready --json`
- Ran `nixfmt` on the new package
- `aarch64-linux` uses the matching upstream arm64 tarball (hash verified from the npm tarball; not executed locally)

## Things not done

- No update script: the derivation fetches two platform-specific npm tarballs, so `nix-update-script` would only update the current platform's hash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604743
base-commit: 9511b5a9f4ecaf4f9fb171e6e3d15e12ffdc5b0e
