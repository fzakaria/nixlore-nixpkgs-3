From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go: 1.5 darwin
Date: Sun, 30 Aug 2015 14:21:15 +0000
Message-ID: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build issues on Darwin.

I would prefer to keep CGO enabled but it seems like go 1.5 now depends on dsymutil and the Darwin stdenv provides a [dummy version of it](https://github.com/NixOS/nixpkgs/blob/fa9c81f69468098e0dd0ca79ea4d2ef74ec6bc0c/pkgs/os-specific/darwin/binutils/default.nix#L15.

Related issues:
- https://github.com/NixOS/nixpkgs/issues/9437
- https://github.com/golang/go/issues/11887
- https://github.com/golang/go/issues/11994

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9558
base-commit: c2c70b5edd59a4364f8a81d1667a3ed7e9f1f49c
