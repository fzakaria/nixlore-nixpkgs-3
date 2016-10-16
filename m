From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build haskell package 'mysql' on 16.09 (16.09.741.354fd37)
Date: Sun, 16 Oct 2016 11:21:24 +0000
Message-ID: <19593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19593
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build fails while compiling `mysql` package.
### Steps to reproduce

Run: `nix-env -f '<nixpkgs>' -iA haskellPackages.mysql`. See output below.
```
☭ nix-env -f '<nixpkgs>' -iA haskellPackages.mysql
replacing old ‘mysql-5.5.48’
installing ‘mysql-0.1.1.8’
these derivations will be built:
  /nix/store/ipzlmzsn40dhgzpr0g4s6bv53y3kv048-mysql-0.1.1.8.drv
building path(s) ‘/nix/store/56cnrd7mlr0az3g1qi21lxjwcsnkr1fh-mysql-0.1.1.8’
setupCompilerEnvironmentPhase
Build with /nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/hfz10zqizkmksjmr8d0p6lx9w4lwawnq-mysql-0.1.1.8.tar.gz
source root is mysql-0.1.1.8
setting SOURCE_DATE_EPOCH to timestamp 1427228529 of file mysql-0.1.1.8/Setup.lhs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-mysql-0.1.1.8.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-mysql-0.1.1.8.drv-0/Main.o )

Setup.lhs:39:41: error:
    • No instance for (ConstOrId
                         (IO (Maybe FilePath))
                         (ProgramSearchPath -> IO (Maybe (FilePath, [FilePath]))))
        arising from a use of ‘constOrId’
        (maybe you haven't applied a function to enough arguments?)
    • In the expression:
        constOrId
        $ liftM2
            mplus
            (findProgramLocation verbosity "mysql_config")
            (findProgramLocation verbosity "mysql_config5")
      In the ‘programFindLocation’ field of a record
      In the expression:
        (simpleProgram "mysql_config")
          {programFindLocation = \ verbosity
                                   -> constOrId
                                      $ liftM2
                                          mplus
                                          (findProgramLocation verbosity "mysql_config")
                                          (findProgramLocation verbosity "mysql_config5")}
builder for ‘/nix/store/ipzlmzsn40dhgzpr0g4s6bv53y3kv048-mysql-0.1.1.8.drv’ failed with exit code 1
error: build of ‘/nix/store/ipzlmzsn40dhgzpr0g4s6bv53y3kv048-mysql-0.1.1.8.drv’ failed
```
## Technical details
```
☭ nix-channel --list && nix-env --version && nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
nixpkgs https://nixos.org/channels/nixos-16.09
nix-env (Nix) 1.11.2
"16.09.741.354fd37"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19593
