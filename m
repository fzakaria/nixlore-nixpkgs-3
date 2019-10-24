From: "v217" <v217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: failure building hoogle env
Date: Thu, 24 Oct 2019 12:17:41 +0000
Message-ID: <71900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71900
X-GitHub-Login: v217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the guide
https://nixos.org/nixpkgs/manual/#how-to-install-a-compiler-with-libraries-hoogle-and-documentation-indexes

and got this error

`error: removing extended attribute 'btrfs.compression' from '/nix/store/2jfcllbzmlg37dm57bhz6kbar3ajvrm7-hoogle-local-0.1/share/doc/hoogle/hslogo-16.png': Permission denied
`

or the full output after running `nix-env -f "<nixpkgs>" -iA myHaskellEnv`:
```
replacing old 'ghc-8.6.5'
installing 'ghc-8.6.5-with-packages'
these derivations will be built:
  /nix/store/r2sx0maxhhyhvyxkyaxls6kvsh2hb0yk-hoogle-local-0.1.drv
  /nix/store/4b9j40v9vz0b15pa1ypbd2qi4dfzh2a2-ghc-8.6.5-with-packages.drv
building '/nix/store/r2sx0maxhhyhvyxkyaxls6kvsh2hb0yk-hoogle-local-0.1.drv'...
importing builtin packages
importing other packages
building hoogle database
Starting generate
[1/83] Cabal... 1.89s
[9/83] base... 1.49s      
[15/83] containers... 0.77s
[30/83] ghc... 5.22s                              
[35/83] ghc-prim... 0.82s   
[55/83] process-extras... 0.04s
[74/83] text... 0.19s            
[81/83] vector... 0.57s             
[83/83] zlib... 0.08s 
Found 25 warnings when processing items

Reordering items... 0.05s
Writing tags... 0.37s
Writing names... 0.16s
Writing types... 2.10s
Took 18.33s
building haddock index
finishing up
error: removing extended attribute 'btrfs.compression' from '/nix/store/2jfcllbzmlg37dm57bhz6kbar3ajvrm7-hoogle-local-0.1/share/doc/hoogle/hslogo-16.png': Permission denied

```
I use nixpkgs 19.09 on ubuntu.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71900
