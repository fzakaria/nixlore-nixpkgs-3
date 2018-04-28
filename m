From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idris executables do not run
Date: Sat, 28 Apr 2018 17:29:14 +0000
Message-ID: <39655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39655
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ idris 2_goodies.idr -o out && ./out
./out: relocation error: /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc.so.6: symbol _dl_exception_create, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
```

### Steps to reproduce

I used  the following for the .idr file compiled above:

```
module Main
main: IO ()
main = pure ()

-- Need to figure out hide
-- %hide Point
-- data Point a = Point a a

data Tree a             = Leaf a | Branch (Tree a) (Tree a)

fringe                     :  Tree a -> List a
fringe (Leaf x)            =  [x]
fringe (Branch left right) =  fringe left ++ fringe right

aTree: Tree Int
aTree = Branch (Branch (Leaf 10)(Leaf (-5))) (Leaf 3)

aTreeOut: List Int
aTreeOut = fringe aTree

treePrints: IO ()
treePrints = do
  print aTreeOut
  putStrLn "hi"
```


## Technical details

Seem to have a bit of an issue right now with this:

```
$ `nix-shell -p nix-info --run "nix-info -m"`
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
bash: -: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39655
