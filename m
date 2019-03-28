From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ghc.withPackages: can add user arguments to wrapper
Date: Thu, 28 Mar 2019 04:40:56 +0000
Message-ID: <58341.c477445400@nixpkgs.nixlore.dev>
In-Reply-To: <58341@nixpkgs.nixlore.dev>
References: <58341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58341#issuecomment-477445400
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've always only used nix since I always had problems with either stack or cabal. I've followed your advice and created this cabal.project file:
```
packages:
	./
	/home/teto/netlink-hs
```
then ran `cabal new-build -v daemon`
```
Preprocessing executable 'hsc2hs' for hsc2hs-0.68.4..
Building executable 'hsc2hs' for hsc2hs-0.68.4..
creating dist/build/hsc2hs
creating dist/build/hsc2hs/hsc2hs-tmp
/nix/store/vw0miqzi5jnf657g9ydd0qbz7sznd8b6-ghc-8.6.4-with-packages/bin/ghc --make -no-link -fbuilding-cabal-package -O -static -outputdir dist/build/hsc2hs/hsc2hs-tmp -odir dist/build/hsc2hs/hsc2hs-tmp -hidir dist/build/hsc2hs/hsc2hs-tmp -stubdir dist/build/hsc2hs/hsc2hs-tmp -i -idist/build/hsc2hs/hsc2hs-tmp -i. -idist/build/hsc2hs/autogen -idist/build/global-autogen -Idist/build/hsc2hs/autogen -Idist/build/global-autogen -Idist/build/hsc2hs/hsc2hs-tmp -optP-include -optPdist/build/hsc2hs/autogen/cabal_macros.h -hide-all-packages -Wmissing-home-modules -no-user-package-db -package-db /home/teto/.cabal/store/ghc-8.6.4/package.db -package-db dist/package.conf.inplace -package-id base-4.12.0.0 -package-id containers-0.6.0.1 -package-id directory-1.3.3.0 -package-id filepath-1.4.2.1 -package-id process-1.6.5.0 -XHaskell2010 C Common CrossCodegen DirectCodegen Flags HSCParser ATTParser UtilsCodegen Paths_hsc2hs ./Main.hs -hide-all-packages
[ 1 of 10] Compiling ATTParser        ( ATTParser.hs, dist/build/hsc2hs/hsc2hs-tmp/ATTParser.o )
[ 2 of 10] Compiling Common           ( Common.hs, dist/build/hsc2hs/hsc2hs-tmp/Common.o )
[ 3 of 10] Compiling Flags            ( Flags.hs, dist/build/hsc2hs/hsc2hs-tmp/Flags.o )
[ 4 of 10] Compiling HSCParser        ( HSCParser.hs, dist/build/hsc2hs/hsc2hs-tmp/HSCParser.o )
[ 5 of 10] Compiling C                ( C.hs, dist/build/hsc2hs/hsc2hs-tmp/C.o )
[ 6 of 10] Compiling CrossCodegen     ( CrossCodegen.hs, dist/build/hsc2hs/hsc2hs-tmp/CrossCodegen.o )
[ 7 of 10] Compiling Paths_hsc2hs     ( dist/build/hsc2hs/autogen/Paths_hsc2hs.hs, dist/build/hsc2hs/hsc2hs-tmp/Paths_hsc2hs.o )
[ 8 of 10] Compiling UtilsCodegen     ( UtilsCodegen.hs, dist/build/hsc2hs/hsc2hs-tmp/UtilsCodegen.o )
[ 9 of 10] Compiling DirectCodegen    ( DirectCodegen.hs, dist/build/hsc2hs/hsc2hs-tmp/DirectCodegen.o )
[10 of 10] Compiling Main             ( Main.hs, dist/build/hsc2hs/hsc2hs-tmp/Main.o )
Linking...
/nix/store/vw0miqzi5jnf657g9ydd0qbz7sznd8b6-ghc-8.6.4-with-packages/bin/ghc --make -fbuilding-cabal-package -O -static -outputdir dist/build/hsc2hs/hsc2hs-tmp -odir dist/build/hsc2hs/hsc2hs-tmp -hidir dist/build/hsc2hs/hsc2hs-tmp -stubdir dist/build/hsc2hs/hsc2hs-tmp -i -idist/build/hsc2hs/hsc2hs-tmp -i. -idist/build/hsc2hs/autogen -idist/build/global-autogen -Idist/build/hsc2hs/autogen -Idist/build/global-autogen -Idist/build/hsc2hs/hsc2hs-tmp -optP-include -optPdist/build/hsc2hs/autogen/cabal_macros.h -L -hide-all-packages -Wmissing-home-modules -no-user-package-db -package-db /home/teto/.cabal/store/ghc-8.6.4/package.db -package-db dist/package.conf.inplace -package-id base-4.12.0.0 -package-id containers-0.6.0.1 -package-id directory-1.3.3.0 -package-id filepath-1.4.2.1 -package-id process-1.6.5.0 -XHaskell2010 C Common CrossCodegen DirectCodegen Flags HSCParser ATTParser UtilsCodegen Paths_hsc2hs ./Main.hs -o dist/build/hsc2hs/hsc2hs -hide-all-packages
ghc: unrecognised flag: -L
did you mean one of:
  -L
  -D
  -F

```
Not sure why ghc doesn't recognize the -L flag; also I use https://github.com/haskell/haskell-ide-engine which doesn't support yet new-style so if you had an old-style recommandation, that would be great as well.
