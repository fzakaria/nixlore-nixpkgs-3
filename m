From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [HaskellNG] Go back to forcing locale
Date: Fri, 23 Jan 2015 00:17:58 +0000
Message-ID: <5904.c71126365@nixpkgs.nixlore.dev>
In-Reply-To: <5904@nixpkgs.nixlore.dev>
References: <5904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5904#issuecomment-71126365
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[shana@lenalee:~/programming/haddock]$ NIX_PATH='nixpkgs=/home/shana/programming/nixpkgs' nix-shell --pure

[nix-shell:~/programming/haddock]$ cat shell.nix  
with (import <nixpkgs> {}).pkgs;
let pkg = myHaskellngPackages_7101.callPackage
            ({ mkDerivation, base, Cabal, directory, filepath, haddock-api
             , process, stdenv, glibcLocales
             }:
             mkDerivation {
               pname = "haddock";
               version = "2.16.0";
               src = /home/shana/programming/haddock;
               isLibrary = false;
               isExecutable = true;
               buildDepends = [ base haddock-api glibcLocales ];
               testDepends = [ base Cabal directory filepath process ];
               preCheck = "unset GHC_PACKAGE_PATH";
               homepage = "http://www.haskell.org/haddock/";
               description = "A documentation-generation tool for Haskell libraries";
               license = stdenv.lib.licenses.bsd3;
             }) {};
in
  pkg.env

[nix-shell:~/programming/haddock]$ locale                                                                                                                                                                                                                                       
LANG=
LC_CTYPE="POSIX"
LC_NUMERIC="POSIX"
LC_TIME="POSIX"
LC_COLLATE="POSIX"
LC_MONETARY="POSIX"
LC_MESSAGES="POSIX"
LC_PAPER="POSIX"
LC_NAME="POSIX"
LC_ADDRESS="POSIX"
LC_TELEPHONE="POSIX"
LC_MEASUREMENT="POSIX"
LC_IDENTIFICATION="POSIX"
LC_ALL=
```
