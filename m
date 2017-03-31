From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs (head): Fix infinite recursion ...
Date: Fri, 31 Mar 2017 18:47:54 +0000
Message-ID: <24510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24510
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... in hscolour when building packages.

###### Motivation for this change
Haskell packages won't build under ghcjsHEAD.

Using the following default.nix:
```
{ nixpkgs ? import ../../nixpkgs {}, compiler ? "ghcjsHEAD" }:
let f = { mkDerivation, base, stdenv }:
  mkDerivation {
    pname = "some-pkg";
    version = "0.0.1";
    src = ./.;
    isLibrary = true;
    isExecutable = true;
    libraryHaskellDepends = [ base ];
    executableHaskellDepends = [ base ];
    license = stdenv.lib.licenses.mit;
  };
in {
  some-pkg = nixpkgs.haskell.packages.${compiler}.callPackage f {};
}
```
the build fails with:
```
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘some-pkg-0.0.1’ at /home/jordan/repos/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:173:3:
while evaluating the attribute ‘setupCompilerEnvironmentPhase’ of the derivation ‘Cabal-1.24.0.0’ at /home/jordan/repos/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:173:3:
while evaluating ‘optionalString’ at /home/jordan/repos/nixpkgs/lib/strings.nix:138:26, called from /home/jordan/repos/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:205:7:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘hscolour-1.24.1’ at /home/jordan/repos/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:173:3:
infinite recursion encountered, at undefined position
```

when built with the following command:
```
nix-build -A some-pkg --show-trace
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24510
base-commit: 739ecca4b55faecc3dba88dbdbf470a214570f9e
