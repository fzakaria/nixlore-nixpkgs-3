From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 11:03:10 +0000
Message-ID: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If `enableSeparateDataOutput` is enabled, and if custom outputs are specified (which do not contain `data`) then the build fails.

### Steps to reproduce

Create a haskell package with `enableSeparateDataOutput = true;` and `outputs = ["out"]`

## Technical details

The [generic builder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix) assumes that [`enableSeparateDataOutput == true` implies that `$data` is set](https://github.com/NixOS/nixpkgs/blob/b0bdf778bd113fec202f5ee4ab32a53d8f608b36/pkgs/development/haskell-modules/generic-builder.nix#L362). This is not guaranteed in case of [custom outputs](https://github.com/NixOS/nixpkgs/blob/b0bdf778bd113fec202f5ee4ab32a53d8f608b36/pkgs/development/haskell-modules/generic-builder.nix#L194).

Found in [current master](b0bdf778bd113fec202f5ee4ab32a53d8f608b36).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35032
