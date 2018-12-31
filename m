From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrade to 18.09 - intero fails to execute - possibly due to glibc
Date: Mon, 31 Dec 2018 21:25:37 +0000
Message-ID: <53129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53129
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is a cabal / ghc / intero / nix issue with that in mind:

I've recently upgrade to Nixos 18.09 from 18.03, and now intero seems to run into an issue of:
```
Configuring GHCi with the following packages: app
Intero 0.1.34 (GHC 8.4.3)
Type :intro and press enter for an introduction of the standard commands.

<command line>: can't load .so/.DLL for: /nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib/ghc-8.4.3/ghc-prim-0.5.2.0/libHSghc-prim-0.5.2.0-ghc8.4.3.so (/nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libm.so.6: version `GLIBC_2.27' not found (required by /nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib/ghc-8.4.3/ghc-prim-0.5.2.0/libHSghc-prim-0.5.2.0-ghc8.4.3.so))
```
I've tried removing the `.stack-work` directory with no change in behavior.

I've tried adding `glibc` to the nix `packages` in stack.yaml which fails with:
```
Using main module: 1. Package `app' component exe:app with main-is file: /home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/src/Main.hs
Chart-1.9: unregistering (flags changed from ["--extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include","--extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include","--extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib","--extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib","--extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib","--extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib"] to ["--extra-include-dirs=/nix/store/f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include","--extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include","--extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include","--extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib","--extra-lib-dirs=/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib","--extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib","--extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib","--extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib"])
Chart-cairo-1.9: unregistering (missing dependencies: Chart)
ceriumyankeeavocado-0.1.0.0: unregistering (missing dependencies: Chart, Chart-cairo, thyme)
thyme-0.3.5.5: unregistering (flags changed from ["--extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include","--extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include","--extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib","--extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib","--extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib","--extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib"] to ["--extra-include-dirs=/nix/store/f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include","--extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include","--extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include","--extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib","--extra-lib-dirs=/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib","--extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib","--extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib","--extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib"])
thyme-0.3.5.5: configure
Chart-1.9: configure

Error: 
--  While building package Chart-1.9 using:
      /home/chris/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1 configure --with-ghc=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/bin/ghc --with-ghc-pkg=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/bin/ghc-pkg --user --package-db=clear --package-db=global --package-db=/home/chris/.stack/snapshots/x86_64-linux-nix/lts-12.12/8.4.3/pkgdb --package-db=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/pkgdb --libdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/lib --bindir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/bin --datadir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/share --libexecdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/libexec --sysconfdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/etc --docdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/Chart-1.9 --htmldir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/Chart-1.9 --haddockdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/Chart-1.9 --dependency=array=array-0.5.2.0 --dependency=base=base-4.11.1.0 --dependency=colour=colour-2.3.4-C3PVIHDZkyCIpOJGl3M0hE --dependency=data-default-class=data-default-class-0.1.2.0-2kYzERBLX3wJoPfj7mwVvW --dependency=lens=lens-4.16.1-GeAlAh4cVDbGTwh8cjNcYq --dependency=mtl=mtl-2.2.2 --dependency=old-locale=old-locale-1.0.0.7-26K7wLFR2jK44UeOklvTCh --dependency=operational=operational-0.2.3.5-4jEcCWo4nKu1T4LZlKqe58 --dependency=time=time-1.8.0.2 --dependency=vector=vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb --extra-include-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/include --extra-include-dirs=/nix/store/clrgnb0fjvn1b4zhbia6ianjd6nnyv8m-gmp-6.1.2-dev/include --extra-include-dirs=/nix/store/f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include --extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include --extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include --extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib --extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib --extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib --extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib
    Process exited with code: ExitFailure 127
    Logs have been written to: /home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/logs/Chart-1.9.log

    /home/chris/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3: relocation error: /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6: symbol _dl_exception_create, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference


--  While building package thyme-0.3.5.5 using:
      /home/chris/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1 configure --with-ghc=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/bin/ghc --with-ghc-pkg=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/bin/ghc-pkg --user --package-db=clear --package-db=global --package-db=/home/chris/.stack/snapshots/x86_64-linux-nix/lts-12.12/8.4.3/pkgdb --package-db=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/pkgdb --libdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/lib --bindir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/bin --datadir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/share --libexecdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/libexec --sysconfdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/etc --docdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/thyme-0.3.5.5 --htmldir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/thyme-0.3.5.5 --haddockdir=/home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/install/x86_64-linux-nix/lts-12.12/8.4.3/doc/thyme-0.3.5.5 --dependency=QuickCheck=QuickCheck-2.11.3-3XHQpBYb83U2mMvNz2AjQX --dependency=aeson=aeson-1.3.1.1-1OkqdtyvGki5l4J1NAv2t2 --dependency=attoparsec=attoparsec-0.13.2.2-4Pinsgh4vTk6NhkexjmpGO --dependency=base=base-4.11.1.0 --dependency=bytestring=bytestring-0.10.8.2 --dependency=containers=containers-0.5.11.0 --dependency=deepseq=deepseq-1.4.3.0 --dependency=mtl=mtl-2.2.2 --dependency=old-locale=old-locale-1.0.0.7-26K7wLFR2jK44UeOklvTCh --dependency=profunctors=profunctors-5.2.2-A9kAiHja4qs5pJC3cE5Vj8 --dependency=random=random-1.1-9LLJAJa4iQFLJiLXBOBXBV --dependency=text=text-1.2.3.1-8ApPkOe77J58YHRjtBm7I8 --dependency=time=time-1.8.0.2 --dependency=vector=vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb --dependency=vector-space=vector-space-0.13-GUj35p8MCAg18SrOU8KiEz --dependency=vector-th-unbox=vector-th-unbox-0.2.1.6-4zK7oCb71eH1479ZMEneUA --extra-include-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/include --extra-include-dirs=/nix/store/clrgnb0fjvn1b4zhbia6ianjd6nnyv8m-gmp-6.1.2-dev/include --extra-include-dirs=/nix/store/f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include --extra-include-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/include --extra-include-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/include --extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib --extra-lib-dirs=/nix/store/8h3fdgpq66w8kxzxn49s706505a7ihnr-ghc-8.4.3/lib --extra-lib-dirs=/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0/lib --extra-lib-dirs=/nix/store/sbdmfyl43aa3nxc4f5gn27kyr9xzywyb-git-2.18.1/lib
    Process exited with code: ExitFailure 127
    Logs have been written to: /home/chris/mount/home/chrisnixtrans/Haskell/HeliumGrape/.stack-work/logs/thyme-0.3.5.5.log

    /home/chris/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3: relocation error: /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6: symbol _dl_exception_create, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference


```
## Technical details
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.09.1829.0396345b794 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(chris): `"nixos-18.09.1829.0396345b794, unstable-19.03pre161545.7c73f53d836"`
 - channels(root): `"nixos-18.09, unstable-19.03pre161545.7c73f53d836"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53129
