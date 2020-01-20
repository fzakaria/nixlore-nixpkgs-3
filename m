From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Jan 2020 18:10:51 +0000
Message-ID: <76653.c576382831@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576382831
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.  I'm really excited to see any incremental improvement to the Agda packaging merged, and I'm new to Agda so the following might be my confusion more than any problem with this PR, but here are two things I ran into while trying to review this:

While trying to build `hello-world.agda`:
```
module hello-world where
open import IO
main = run (putStrLn "Hello, World!")
```

1. I found that I needed to specify `--include-path=.` or I get this error message:
```
$ agda -l standard-library hello-world.agda
/home/chkno/hello-world.agda:1,8-19
The name of the top level module does not match the file name. The
module hello-world should be defined in one of the following files:
  /nix/store/...-standard-library-1.2/src/hello-world.agda
  /nix/store/...-standard-library-1.2/src/hello-world.lagda
  /nix/store/...-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/hello-world.agda
  /nix/store/...-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/hello-world.lagda
```

2. When I try to compile with `-c`, I get this error message:
```
$ agda -l standard-library --include-path=. -c ./hello-world.agda
Calling: ghc -O -o /home/chkno/hello-world -Werror -i/home/chkno -main-is MAlonzo.Code.QhelloZ45Zworld /home/chkno/MAlonzo/Code/QhelloZ45Zworld.hs --make -fwarn-incomplete-patterns -fno-warn-overlapping-patterns
[ 1 of 84] Compiling MAlonzo.RTE      ( MAlonzo/RTE.hs, MAlonzo/RTE.o )
Compilation error:

MAlonzo/RTE.hs:13:1: error:
    Could not find module ‘Numeric.IEEE’
    Use -v to see a list of the files searched for.
   |
13 | import Numeric.IEEE ( IEEE(identicalIEEE) )
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
