From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: Don't pass buildInputs to stdenv builder in nativeBuildInputs
Date: Thu, 02 Mar 2017 01:42:10 +0000
Message-ID: <23374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23374
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way of solving the biggest problem described in #4855.

This does not rename anything and (at least doesn't intend to) change anything wrt. how the semantics of `buildInputs` and `nativeBuildInputs` work inside the builder script. But it does solve the problem of `foo.buildInputs` (or `echo $buildInputs` in a nix-shell) giving an unexpected result.

Needs a bit more testing, but in case this doesn't cause major breakage I'd propose this for 17.03. The reason for that being the new `overrideAttrs` function we merged earlier, which gets rid of another well-known `buildInputs` vs `nativeBuildInputs` wart when using `overrideDerivation`.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23374
base-commit: 64d4bfd1397b48236199a660c49ad60f13188365
