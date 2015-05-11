From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken dependency(ies) in haskell warp
Date: Mon, 11 May 2015 19:26:46 +0000
Message-ID: <7812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7812
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So on the latest unstable release `15.05pre61966.75ebc3c (Dingo)` haskellng packages depending on text seem to fail

```
$ cat default.nix
{ stdenv, haskellngPackages}:
let
  env = haskellngPackages.ghcWithPackages (p: with p; [
      warp
  ]);
in
  stdenv.mkDerivation {
    name        = "project-name";
    buildInputs = [env];
    shellHook   = ''
      export NIX_GHC="${env}/bin/ghc"
      export NIX_GHCPKG="${env}/bin/ghc-pkg"
      export NIX_GHC_DOCDIR="${env}/share/doc/ghc/html"
      export NIX_GHC_LIBDIR=$( $NIX_GHC --print-libdir )
      '';
  }
$ nix-shell
these derivations will be built:
  /nix/store/nmzxd9fym2z7xypcg7iyhj04myrizs0m-ghc-7.10.1.drv
building path(s) ‘/nix/store/2a4fys3z74vn2ididphc5aayxmk5d53a-ghc-7.10.1’
created 141 symlinks in user environment
There are problems in package warp-3.0.13:
  dependency "text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91" doesn't exist
There are problems in package streaming-commons-0.1.12:
  dependency "text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91" doesn't exist
There are problems in package wai-3.0.2.3:
  dependency "text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91" doesn't exist
There are problems in package case-insensitive-1.2.0.4:
  dependency "text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91" doesn't exist
There are problems in package http-date-0.0.6:
  dependency "attoparsec-0.12.1.6-2dceb091855fa2d2aff2ca4101afc493" doesn't exist
Warning: haddock-interfaces: /nix/store/swccw1kd02wccn69iwrrpihyjv4qis70-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html/nats.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/swccw1kd02wccn69iwrrpihyjv4qis70-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html doesn't exist or isn't a directory
There are problems in package http-types-0.8.6:
  dependency "text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
warp-3.0.13
streaming-commons-0.1.12
wai-3.0.2.3
case-insensitive-1.2.0.4
http-date-0.0.6
http-types-0.8.6
builder for ‘/nix/store/nmzxd9fym2z7xypcg7iyhj04myrizs0m-ghc-7.10.1.drv’ failed with exit code 1
error: build of ‘/nix/store/nmzxd9fym2z7xypcg7iyhj04myrizs0m-ghc-7.10.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

Any suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7812
