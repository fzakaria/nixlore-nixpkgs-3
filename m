From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate AsciiDoc to TeXLive, mark Tetex as broken
Date: Mon, 09 Jan 2017 20:23:54 +0000
Message-ID: <21770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21770
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The source archive URL for tetex [is broken](http://downforeveryoneorjustme.com/cam.ctan.org). In fact, the whole subdomain is. Here's a build log:
```
code/nixpkgs > nix-build -A tetex
these derivations will be built:
  /nix/store/dn0a380kgqs23kbfd56dqqm93bwxyppv-tetex-src-3.0.tar.gz.drv
  /nix/store/r2sykvgi6zy3hb35ri9k9a634adbknfp-tetex-texmf-3.0.tar.gz.drv
  /nix/store/ip8ixqwr0pyfdhkgnls4csc35dmmbzrn-tetex-3.0.drv
building path(s) ‘/nix/store/bpv21kakgqx17va7ajc6hnbqv7nlld34-tetex-src-3.0.tar.gz’
building path(s) ‘/nix/store/ajq6rxxcjqzryn355py4gpvcvcx5fvj2-tetex-texmf-3.0.tar.gz’

trying ftp://cam.ctan.org/tex-archive/systems/unix/teTeX/current/distrib/tetex-texmf-3.0.tar.gz

trying ftp://cam.ctan.org/tex-archive/systems/unix/teTeX/current/distrib/tetex-src-3.0.tar.gz
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'cam.ctan.org'
error: cannot download tetex-texmf-3.0.tar.gz from any mirror
builder for ‘/nix/store/r2sykvgi6zy3hb35ri9k9a634adbknfp-tetex-texmf-3.0.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ip8ixqwr0pyfdhkgnls4csc35dmmbzrn-tetex-3.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ip8ixqwr0pyfdhkgnls4csc35dmmbzrn-tetex-3.0.drv’ failed
```

### Steps to reproduce
```
nix-build -A tetex
```

## Technical details
* System: 17.03pre98383.7ee897a (Gorilla)
* Nix version: nix-env (Nix) 1.11.5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21770
