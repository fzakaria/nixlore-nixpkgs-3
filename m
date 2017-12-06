From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitit is broken
Date: Wed, 06 Dec 2017 08:45:56 +0000
Message-ID: <32377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32377
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't install Gitit.

### Steps to reproduce

`nix-env -iA nixos.haskellPackages.gitit`

This ends with
```
setupCompileFlags: -package-db=/tmp/nix-build-gitit-0.12.2.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-gitit-0.12.2.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/c11l2mcdjwwgviiz6d9jg6x14zsxxjp9-gitit-0.12.2.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --datadir=/nix/store/270ybd2mk5y66fhmyag7id8wp85d6rxa-gitit-0.12.2.1-data/share/ghc-8.0.2 --docdir=/nix/store/df9y78f8gm97zcfl7wv52xlg4zw3vkcq-gitit-0.12.2.1-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-gitit-0.12.2.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/c11l2mcdjwwgviiz6d9jg6x14zsxxjp9-gitit-0.12.2.1/lib/ghc-8.0.2/gitit-0.12.2.1 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections
Configuring gitit-0.12.2.1...
Setup: Encountered missing dependencies:
hoauth2 >=0.4.2 && <0.6
builder for ‘/nix/store/2x33knpy4fak1kjlcpgwh180fw0fjv37-gitit-0.12.2.1.drv’ failed with exit code 1
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.2, NixOS, 18.03pre121253.2f1a818d00 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(pe): `"nixos-18.03pre121253.2f1a818d00, nixos-stable-16.03.1349.dda40aa8d1"`
 - channels(root): `"nixos-18.03pre121253.2f1a818d00"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32377
