From: "nikoshell" <nikoshell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stay: init at 0.1.0
Date: Fri, 01 Jan 2027 13:24:25 +0000
Message-ID: <610149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610149
X-GitHub-Login: nikoshell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `stay`, a lightweight Linux terminal session manager written in Blood. It supports detach/reattach, multiple clients, output replay, and adopting already-running processes with `stay adopt <pid>`.

Upstream: https://github.com/nikoshell/stay

## Things done

- Added package at `pkgs/by-name/st/stay/package.nix`
- Added `nikoshell` to `maintainers/maintainer-list.nix` in a separate commit
- Formatted with `nixfmt`
- Builds from the pinned upstream `0.1.0` tag using the pinned Blood `0.0.30` toolchain release

## Testing

- `nixfmt --check maintainers/maintainer-list.nix pkgs/by-name/st/stay/package.nix`
- Upstream CI runs `blood check`, `blood test`, `blood lint`, `blood build -o stay`, and `python3 tests/e2e.py ./stay`
- Platform: `x86_64-linux` only, matching upstream support

Note: this is the first Nixpkgs packaging of `stay`; the derivation currently uses the upstream prebuilt Blood toolchain tarball with `autoPatchelfHook`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610149
base-commit: 8595006e01df120f1c16b42fe9f8c6ac6b5f8af4
