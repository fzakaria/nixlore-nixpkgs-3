From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Jan 2020 19:39:23 +0000
Message-ID: <76653.c576407074@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576407074
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> While trying to build `hello-world.agda`:
> 
> ```
> module hello-world where
> open import IO
> main = run (putStrLn "Hello, World!")
> ```
> 
>     1. I found that I needed to specify `--include-path=.` or I get this error message:
> 
> 
> ```
> $ agda -l standard-library hello-world.agda
> /home/chkno/hello-world.agda:1,8-19
> The name of the top level module does not match the file name. The
> module hello-world should be defined in one of the following files:
>   /nix/store/...-standard-library-1.2/src/hello-world.agda
>   /nix/store/...-standard-library-1.2/src/hello-world.lagda
>   /nix/store/...-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/hello-world.agda
>   /nix/store/...-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/hello-world.lagda
> ```

You seem to be correct about this, I had really only tried it out with a defaults file in place. The options I can see include adding `-i .` to the agda wrapper or updating the documentation to state that `-i .` is needed.

>     1. When I try to compile with `-c`, I get this error message:
> 
> 
> ```
> $ agda -l standard-library --include-path=. -c ./hello-world.agda
> Calling: ghc -O -o /home/chkno/hello-world -Werror -i/home/chkno -main-is MAlonzo.Code.QhelloZ45Zworld /home/chkno/MAlonzo/Code/QhelloZ45Zworld.hs --make -fwarn-incomplete-patterns -fno-warn-overlapping-patterns
> [ 1 of 84] Compiling MAlonzo.RTE      ( MAlonzo/RTE.hs, MAlonzo/RTE.o )
> Compilation error:
> 
> MAlonzo/RTE.hs:13:1: error:
>     Could not find module ‘Numeric.IEEE’
>     Use -v to see a list of the files searched for.
>    |
> 13 | import Numeric.IEEE ( IEEE(identicalIEEE) )
>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> ```

Do you definitely have the haskell package `ieee` installed? This is the error you get when you don't have that installed. (For instance I have a global `

```
(haskellPackages.ghcWithHoogle
    (haskellPackages: with haskellPackages; [
      lens
      arrows
      process
      containers
      parsec
      multimap
      quickcheck-with-counterexamples
      cassava
      diagrams
      ieee
    ]))
```
installed (only ieee out of these should be necessary)
