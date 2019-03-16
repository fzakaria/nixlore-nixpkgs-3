From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda doesn't build in master
Date: Sat, 16 Mar 2019 09:50:43 +0000
Message-ID: <57746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57746
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.Agda` fails to build in `master`, though it works in `18.09`. Presumably related to the ghc version, so this is an issue related to but not the same as #53396

### Steps to reproduce
```
~ » nix-env -f "<nixpkgs>" -iA haskellPackages.Agda                                                                         lev@dellian
installing 'Agda-2.5.4.2'
these derivations will be built:
  /nix/store/14ssivmx384whwr5902vas0pin6d066x-Agda-2.5.4.2.drv
building '/nix/store/14ssivmx384whwr5902vas0pin6d066x-Agda-2.5.4.2.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/klw6m24v8w3jbwym2w8gvg7p72pn8qlr-ghc-8.6.4.
unpacking sources
unpacking source archive /nix/store/7d86sgv4my21v3424l1c7vy6jvm3bid1-Agda-2.5.4.2.tar.gz
source root is Agda-2.5.4.2
setting SOURCE_DATE_EPOCH to timestamp 1540830739 of file Agda-2.5.4.2/stack-8.4.4.yaml
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-Agda-2.5.4.2.drv-0/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-Agda-2.5.4.2.drv-0/Main.o )

Setup.hs:23:56: error:
    • Couldn't match type ‘Distribution.System.Platform -> String’
                     with ‘[Char]’
      Expected type: String
        Actual type: Distribution.System.Platform -> String
    • Probable cause: ‘exeExtension’ is applied to too few arguments
      In the second argument of ‘(<.>)’, namely ‘exeExtension’
      In the second argument of ‘(</>)’, namely ‘"agda" <.> exeExtension’
      In the second argument of ‘(</>)’, namely
        ‘"agda" </> "agda" <.> exeExtension’
   |
23 |       agda   = buildDir info </> "agda" </> "agda" <.> exeExtension
   |                                                        ^^^^^^^^^^^^
builder for '/nix/store/14ssivmx384whwr5902vas0pin6d066x-Agda-2.5.4.2.drv' failed with exit code 1
error: build of '/nix/store/14ssivmx384whwr5902vas0pin6d066x-Agda-2.5.4.2.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-3-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(lev): `"nixpkgs-19.09pre172680.92ec809473e"`
 - nixpkgs: `/home/lev/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57746
