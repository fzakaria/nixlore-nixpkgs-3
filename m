From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 17 Jul 2023 16:12:15 +0000
Message-ID: <43795.c1638452289@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1638452289
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee you are right, and I wasn't precise, I mean `static-haskell-nix` as a temporary replacement for `pkgsStatic` for packages that don't compile with `pkgsStatic`, i.e. cross-compiling with `static-haskell-nix` layers propagated to `pkgsCross` instead of `pkgsStatic` in the following snippet:
```
{ nixpkgs ? fetchTarball "https://github.com/NixOS/nixpkgs/archive/bba3474a5798b5a3a87e10102d1a55f19ec3fca5.tar.gz"
, pkgs ? (import nixpkgs {}).pkgsCross.musl64
}:

# ??? Does the following `pkgsStatic` have to be replaced ???
pkgs.pkgsStatic.callPackage ({ mkShell, zlib, pkg-config, file }: mkShell {
    # ...
}) {}
```
