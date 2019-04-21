From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to mapping buildInputs nix package to cabal extra-libraries
Date: Sun, 21 Apr 2019 07:04:56 +0000
Message-ID: <59948.c485230270@nixpkgs.nixlore.dev>
In-Reply-To: <59948@nixpkgs.nixlore.dev>
References: <59948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59948#issuecomment-485230270
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal --extra-lib-dirs  can work.
but when i dd buildInputs and configureFlags = " --extra-lib-dirs=${oracle-instantclient}/lib" ;
it didn't work
```
{ pkgs ? import <nixpkgs> {}} :

with pkgs;
let
  haskellPackages = pkgs.haskellPackages.override {
    overrides = self: super: {
      clntsh = oracle-instantclient ;
    } ;
  } ;
  pkg = haskellPackages.developPackage {
    root = ./.;

    modifier = drv: haskell.lib.overrideCabal drv (attrs: {
      buildTools = (attrs.buildTools or []) ++ [haskellPackages.cabal-install] ;
      configureFlags = " --extra-lib-dirs=${oracle-instantclient}/lib" ;
    }) ;


  } ;
  buildInputs = [ oracle-instantclient ] ;
in pkg.overrideAttrs(attrs: {
  buildInputs = attrs.buildInputs ++ buildInputs ;
})
```
```
[nix-shell:~/tmp/haskell-example/db-to-yaml]$ cabal repl
Warning: The repl command is a part of the legacy v1 style of cabal usage.

Please switch to using either the new project style and the new-repl command
or the legacy v1-repl alias as new-style projects will become the default in
the next version of cabal-install. Please file a bug if you cannot replicate a
working v1- use case with the new-style commands.

For more information, see: https://wiki.haskell.org/Cabal/NewBuild

Preprocessing executable 'db-to-yaml' for db-to-yaml-0.1.0.0..
GHCi, version 8.6.4: http://www.haskell.org/ghc/  :? for help
<command line>: user specified .o/.so/.DLL could not be loaded (dlopen(libclntsh.dylib, 5): image not found)
Whilst trying to load:  (dynamic) clntsh
Additional directories searched: (none)

[nix-shell:~/tmp/haskell-example/db-to-yaml]$ cabal new-repl --extra-lib-dirs=$(nix-build '<nixpkgs>' -A oracle-instantclient)/lib
Build profile: -w ghc-8.6.4 -O1
In order, the following will be built (use -v for more details):
 - db-to-yaml-0.1.0.0 (exe:db-to-yaml) (configuration changed)
Configuring executable 'db-to-yaml' for db-to-yaml-0.1.0.0..
Preprocessing executable 'db-to-yaml' for db-to-yaml-0.1.0.0..
GHCi, version 8.6.4: http://www.haskell.org/ghc/  :? for help
[1 of 5] Compiling Database.Oracle.OCIConstants ( src/Database/Oracle/OCIConstants.hs, interpreted )
[2 of 5] Compiling Database.Oracle.Util ( src/Database/Oracle/Util.hs, interpreted )
[3 of 5] Compiling Database.Oracle.OCIFunctions ( src/Database/Oracle/OCIFunctions.hs, interpreted )
[4 of 5] Compiling Database.Oracle  ( src/Database/Oracle.hs, interpreted )
[5 of 5] Compiling Main             ( src/Main.hs, interpreted )
Ok, five modules loaded.
*Database.Oracle> 
```
