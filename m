From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to mapping buildInputs nix package to cabal extra-libraries
Date: Sun, 21 Apr 2019 06:26:57 +0000
Message-ID: <59948.c485228463@nixpkgs.nixlore.dev>
In-Reply-To: <59948@nixpkgs.nixlore.dev>
References: <59948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59948#issuecomment-485228463
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i add override, it pass the nix-shell. but cabal repl fail!
```
[nix-shell:~/tmp/haskell-example/db-to-yaml]$ cabal new-repl
Resolving dependencies...
Build profile: -w ghc-8.6.4 -O1
In order, the following will be built (use -v for more details):
 - db-to-yaml-0.1.0.0 (exe:db-to-yaml) (first run)
Configuring executable 'db-to-yaml' for db-to-yaml-0.1.0.0..
Preprocessing executable 'db-to-yaml' for db-to-yaml-0.1.0.0..
GHCi, version 8.6.4: http://www.haskell.org/ghc/  :? for help
<command line>: user specified .o/.so/.DLL could not be loaded (dlopen(libclntsh.dylib, 5): image not found)
Whilst trying to load:  (dynamic) clntsh
Additional directories searched: (none)
cabal: repl failed for exe:db-to-yaml from db-to-yaml-0.1.0.0.
```
```
[nix-shell:~/tmp/haskell-example/db-to-yaml]$ ls -l /nix/store/3f6w17mvwwwv7m5yh0395fv4v5fiaa5n-oracle-instantclient-12.2.0.1.0/lib
total 224212
lrwxr-xr-x 1 larluo wheel       100 Jan  1  1970 libclntsh.dylib -> /nix/store/3f6w17mvwwwv7m5yh0395fv4v5fiaa5n-oracle-instantclient-12.2.0.1.0/lib/libclntsh.dylib.12.1
-r--r--r-- 1 larluo wheel  85621532 Jan  1  1970 libclntsh.dylib.12.1
-r--r--r-- 1 larluo wheel   4685408 Jan  1  1970 libclntshcore.dylib.12.1
-r--r--r-- 1 larluo wheel   8179072 Jan  1  1970 libnnz12.dylib
-r--r--r-- 1 larluo wheel   1465312 Jan  1  1970 libocci.dylib
-r--r--r-- 1 larluo wheel   1465312 Jan  1  1970 libocci.dylib.12.1
-r--r--r-- 1 larluo wheel 124769196 Jan  1  1970 libociei.dylib
-r--r--r-- 1 larluo wheel    151756 Jan  1  1970 libocijdbc12.dylib
-r--r--r-- 1 larluo wheel    237788 Jan  1  1970 libons.dylib
-r--r--r-- 1 larluo wheel     84988 Jan  1  1970 liboramysql12.dylib
-r--r--r-- 1 larluo wheel   1267096 Jan  1  1970 libsqlplus.dylib
-r--r--r-- 1 larluo wheel   1639396 Jan  1  1970 libsqlplusic.dylib
```
```
[nix-shell:~/tmp/haskell-example/db-to-yaml]$ cat default.nix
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
      # oracle-instantclient = clntsh ;
    }) ;
  } ;
  buildInputs = [ oracle-instantclient ] ;
in pkg.overrideAttrs(attrs: {
  buildInputs = attrs.buildInputs ++ buildInputs ;
})
```
