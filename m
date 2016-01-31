From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odd `cabal configure` behavior in nix-shell breaks `cabal test`
Date: Sun, 31 Jan 2016 23:10:24 +0000
Message-ID: <12737.c177653997@nixpkgs.nixlore.dev>
In-Reply-To: <12737@nixpkgs.nixlore.dev>
References: <12737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12737#issuecomment-177653997
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly bothersome is how it gets fixed -- the following commands were entered _immediately_ after the log above:
```
[nix-shell:~/src/language-c-quote]$ exit
exit

[deepfire@andromedae:~/src/language-c-quote]$ rm dist -rf

[deepfire@andromedae:~/src/language-c-quote]$ cabal configure --enable-tests
Warning: The package list for 'hackage.haskell.org' does not exist. Run 'cabal
update' to download it.
Resolving dependencies...
[1 of 1] Compiling Main             ( dist/setup/setup.hs, dist/setup/Main.o )
Linking ./dist/setup/setup ...
Configuring language-c-quote-0.11.4...
setup: At least the following dependencies are missing:
HUnit >=1.2 && <1.4,
exception-mtl >=0.3 && <0.5,
exception-transformers >=0.3 && <0.5,
haskell-src-meta >=0.4 && <0.7,
mainland-pretty ==0.4.*,
mtl >=2.0 && <3,
srcloc >=0.4 && <0.6,
syb >=0.3 && <0.7,
symbol >=0.1 && <0.3,
test-framework ==0.8.*,
test-framework-hunit ==0.3.*

[deepfire@andromedae:~/src/language-c-quote]$ cabal --version
cabal-install version 1.22.3.0
using version 1.22.2.0 of the Cabal library 

[deepfire@andromedae:~/src/language-c-quote]$ nsh

[nix-shell:~/src/language-c-quote]$ cabal test
Package has never been configured. Configuring with default flags. If this
fails, please run configure manually.
Warning: The package list for 'hackage.haskell.org' does not exist. Run 'cabal
update' to download it.
Resolving dependencies...
Configuring language-c-quote-0.11.4...
Preprocessing library language-c-quote-0.11.4...
unused terminals: 1
[ 1 of 16] Compiling Language.C.Syntax ( Language/C/Syntax.hs, dist/build/Language/C/Syntax.o )
```
