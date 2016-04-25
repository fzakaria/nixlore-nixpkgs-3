From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compilation: native derivations and `stdenv.cross`
Date: Mon, 25 Apr 2016 06:51:12 +0000
Message-ID: <14965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is closely related to #10874. We've developed a habit to test `stdenv.cross` to find if we're cross-compiling or not. However, that does _not_ work for native build inputs, i.e. they see _the same_ `stdenv` arguments as the cross derivations.

What's worse, I don't think this is easily fixable. We call `stdenv.mkDerivation` with some arguments, and inside this call we call the original and modified `mkDerivation` to produce `nativeDrv` and `crossDrv`. Those arguments have no possibility to differentiate among the two cases during evaluation time. We can still use `crossAttrs`, but that's rather inconvenient if we only want to slightly tweak a substring of a phase or drop a build input.

(Attributes like `stdenv.isLinux` also evaluate the same always, but the problem there is reversed, as discussed in #10874: it shows properties of the build system even though users typically mean the host system.)

## TODO by @Ericson2314
 - [x] Native and cross builds do *not* see the same stdenv
 - [x] #26884 `stdenv.cross` is gone
 - [ ] Formally deprecate `stdenv.is*` with evaluation-time warning
 - [x] #33302 Remove `crossAttrs` (see cross stdenv adapter in `pkgs/stdenv/adapters.nix`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14965
