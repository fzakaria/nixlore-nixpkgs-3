From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Create and debug nix packages
Date: Sun, 03 Apr 2016 21:20:23 +0000
Message-ID: <13202.c205057935@nixpkgs.nixlore.dev>
In-Reply-To: <13202@nixpkgs.nixlore.dev>
References: <13202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13202#issuecomment-205057935
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to add this as an introductory paragraph:

---

If you quickly want to experiment on a new package, consider using `nix-shell default.nix --pure` to create an isolated environment. If you get errors for missing dependencies, extend your `default.nix` with those packages.

``` nix
# example default.nix
{ pkgs ? import /path/to/your/nixpkgs/fork/root {}}:

let
  stdenv = pkgs.stdenv;
  libX11 = pkgs.xlibs.libX11;
  xproto = pkgs.xlibs.xproto;
  electron = pkgs.electron;
in
  stdenv.mkDerivation {
    name = "NAME-0.1";
    src = ./.;
    buildInputs = [ libX11 xproto electron ];
    inherit libX11;
  }
```

The isolated environment adds the `buildInput`'s executables to the `$PATH` environment variable:

``` sh
electron --version
```

Additionally, this isolated environment propagates paths to other derivations, e.g. paths to shared libraries:

``` sh
ls "$libX11/lib"
```

Use `exit` to exit the isolated environment.
