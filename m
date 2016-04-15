From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellpackages.HDBC-mysql fails to build on 16.03
Date: Fri, 15 Apr 2016 22:38:42 +0000
Message-ID: <14752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14752
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

HDBC-mysql haskell package doesn't build. This setup code has had problems in the past:
- https://github.com/bos/hdbc-mysql/pull/11
- https://github.com/hdbc/hdbc-postgresql/pull/32
### Steps to reproduce
```
nix-shell -I https://nixos.org/releases/nixos/16.03/nixos-16.03.581.e409886/nixexprs.tar.xz \
  -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [ HDBC-mysql])"
these derivations will be built:
  /nix/store/vcfrx1w5sk6gri41a5glclzzyzzajl2n-HDBC-mysql-0.6.6.1.drv
  /nix/store/nfzafj8nac1rfir6xhc4pg40x0hirya3-ghc-7.10.3.drv
building path(s) ‘/nix/store/qwj17p3f9zmnnsq94k2gilfw44fqp35w-HDBC-mysql-0.6.6.1’
setupCompilerEnvironmentPhase
Build with /nix/store/zzagkgsmb66gxng1819fyqrz7n08l7j4-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/bg8d9bmskhnb1ydar3mxnkv9amfr28va-HDBC-mysql-0.6.6.1.tar.gz
source root is HDBC-mysql-0.6.6.1
setting SOURCE_DATE_EPOCH to timestamp 1346298003 of file HDBC-mysql-0.6.6.1/Setup.lhs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-HDBC-mysql-0.6.6.1.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-HDBC-mysql-0.6.6.1.drv-0/Main.o )

Setup.lhs:30:7:
    Couldn't match type ‘IO (Maybe FilePath)’
                   with ‘ProgramSearchPath -> IO (Maybe FilePath)’
    Expected type: IO (Maybe FilePath)
                   -> (Maybe FilePath -> IO (Maybe FilePath))
                   -> ProgramSearchPath
                   -> IO (Maybe FilePath)
      Actual type: IO (Maybe FilePath)
                   -> (Maybe FilePath -> IO (Maybe FilePath)) -> IO (Maybe FilePath)
    In a stmt of a 'do' block:
      mysql_config <- findProgramOnPath "mysql_config" verbosity
    In the expression:
      do { mysql_config <- findProgramOnPath "mysql_config" verbosity;
           mysql_config5 <- findProgramOnPath "mysql_config5" verbosity;
           return (mysql_config `mplus` mysql_config5) }
    In the ‘programFindLocation’ field of a record
builder for ‘/nix/store/vcfrx1w5sk6gri41a5glclzzyzzajl2n-HDBC-mysql-0.6.6.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/nfzafj8nac1rfir6xhc4pg40x0hirya3-ghc-7.10.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nfzafj8nac1rfir6xhc4pg40x0hirya3-ghc-7.10.3.drv’ failed
/home/ryantm/.nix-profile/bin/nix-shell: failed to build all dependencies
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ lsb_release -a
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 14.04.4 LTS
Release:    14.04
Codename:   trusty
ryantm@ryantm-dev-1404 ~/p/pololu/s2
```
- Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.10
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  specified directly in nix-shell command

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14752
