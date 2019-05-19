From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pstree is no longer supported on Darwin
Date: Sun, 19 May 2019 21:36:43 +0000
Message-ID: <61725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61725
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#60994 removed the old `pstree` package and aliased it to `psmisc` instead. The problem is, `psmisc` is specifically only supported on Linux (it even lives in the `pkgs/os-specific/linux/` subdirectory), whereas the old `pstree` was supported on Darwin.

### Steps to reproduce

On macOS, run `nix-env -iA nixpkgs.pstree`.

This used to work, but now it tries to install `psmisc` and throws an error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61725
