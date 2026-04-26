From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] task-master-ai: 0.25.1 -> 0.43.1
Date: Sun, 26 Apr 2026 16:56:12 +0000
Message-ID: <513740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513740
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426165612.M0AZx1T9og6or8e4P3V3x_o4CxUy3LNvq_MhBEZI-BU@z>

## Summary

Update `task-master-ai` from 0.25.1 to 0.43.1.

## Changes

- Switched source from GitHub to npm registry tarball — upstream npm tarball contains pre-built `dist/`, avoiding the need to build from a workspace monorepo
- Vendored `package-lock.json` — the npm tarball does not include a lockfile, and the GitHub lockfile is a workspace lockfile with broken entries for standalone use. A generated standalone lockfile is vendored for reproducible dependency resolution
- Patched the tarball's `package.json` with `jq` to remove `.workspaces`, `.devDependencies`, and `.scripts` — these fields break `buildNpmPackage` when installing from a flat tarball
- Removed obsolete `postInstall` step that copied `apps/extension` and `apps/docs` — no longer needed with the npm tarball
- Updated hashes accordingly

## Notes

The upstream GitHub repository is a workspace monorepo (`apps/*`, `packages/*`). The published npm tarball is the built, flat output of that monorepo. Attempting to build from the GitHub source results in peer dependency resolution failures due to the workspace lockfile. The vendored `package-lock.json` was generated from the tarball's `package.json` to capture the correct standalone dependency tree.

## Build

- [x] Built and tested on `x86_64-linux`
- [x] Binary `task-master --version` returns `0.43.1`
- [x] `task-master init` works correctly
- [x] `versionCheckHook` passes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513740
base-commit: 77c718b28b149f353baf5230f8a4e45455944738
