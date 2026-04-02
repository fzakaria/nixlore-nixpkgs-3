From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Thu, 02 Apr 2026 22:11:59 +0000
Message-ID: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260402221159.p6Y8KXhl6Bz2Ky45EfYxWTQHTly-L1K6RLOSCoqXWZA@z>

## Summary

Add [meta-package-manager](https://github.com/kdeldycke/meta-package-manager) (`mpm`), a CLI that wraps multiple package managers (Homebrew, apt, pip, npm, etc.) behind a unified interface.

This PR includes two new dependency packages:
- `python3Packages.extra-platforms` (`14.0.1`): platform and OS detection library
- `python3Packages.click-extra` (`10.3.1`): drop-in replacement for Click with colorful CLI support

It also duplicates https://github.com/NixOS/nixpkgs/pull/592082 and depends on it to upgrade Cloup to its latest 4.0.0.

Both are used as dependencies by `meta-package-manager` and have no other consumers in nixpkgs yet.

## Checklist

- [x] Package paths follow `pkgs/by-name/` and `pkgs/development/python-modules/` conventions
- [x] `meta.maintainers` set (new maintainer entry in separate commit)
- [x] `meta.mainProgram` set to `mpm`
- [x] `meta.license`, `meta.homepage`, `meta.changelog` set
- [x] `pythonImportsCheck` included
- [x] Source fetched from GitHub release tags
- [x] Library packages bundled with their dependent (per `pkgs/README.md` guidelines)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506145
base-commit: 3921a0704ab2b7589fe9a587712866c0ea44c385
