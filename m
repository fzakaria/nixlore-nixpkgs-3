From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.shellFor` environment does not set up LDFLAGS?
Date: Mon, 21 Jan 2019 11:33:19 +0000
Message-ID: <54414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54414
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I create a derivation in `shell.nix` using `pkgs.haskellPackages.shellFor`, and then inside the nix shell, I run `cabal new-build foo`. I get
```
[1 of 2] Compiling Foo ( src/Foo.hs, /home/jojo/dev/dist-newstyle/build/x86_64-linux/ghc-8.4.4/foo-0.0.0/build/Foo.o )
<command line>: can't load .so/.DLL for: libgmpxx.so (libgmpxx.so: cannot open shared object file: No such file or directory)
```
The `gmp` derivation shows up in various places in `env`, e.g. `NIX_TARGET_LDFLAGS`.

### Steps to reproduce

Sorry, could not reproduce something publicly yet.

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-1-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
find: '/nix/var/nix/profiles/per-user': No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54414
