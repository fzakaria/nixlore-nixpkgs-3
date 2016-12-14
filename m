From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs doesn't select correct /bin/sh for cross builds
Date: Wed, 14 Dec 2016 04:02:24 +0000
Message-ID: <21138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21138
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs/build-support/setup-hooks/patch-shebangs.sh` uses `command -v` to determine the substitute for the shebang path. This selects the wrong path during cross-builds and results in x86_64 binaries getting pulled in as dependencies to cross-built binaries that can't possibly use them at runtime.

I don't know if we can reliably pick the correct /bin/sh without it being in the PATH envvar. I presume patchShebangs works fine for binaries that don't overlap with stdenv's and are included in buildInputs.

### Steps to reproduce

If you cross-build some packages to ARM platforms, patchShebangs runs in the fixup phase and run `head -n1 /nix/store/*-glibc-2.24-arm*-bin/bin/sotruss`, you'll see it points to the native /bin/sh rather than the cross one. I was considering a PR to just add `dontPatchShebangs=true;` to the cross build of glibc, but figured it'd be better if the root issue were fixed instead.

## Technical details
* System: "16.03pre75806.77f8f35"
* Nix version: nix-env (Nix) 1.12pre1234_abcdef
* Nixpkgs version: 17.03.git.01febe0 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21138
