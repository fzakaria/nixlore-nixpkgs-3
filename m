From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Wed, 20 Dec 2017 01:38:11 +0000
Message-ID: <32837.c352939440@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352939440
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, on IRC we have verified that nix-instantiate produces the same derivation. However, we noticed there are two text packages in the scope.

```
$ nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1d7f90cba209511ff156914e9c3ee4d638aeeabd.tar.gz -p 'ghc.withPackages (p: with p; [ text turtle ])' --command "ghc-pkg field text id"
id: text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
id: text-1.2.2.2-1cn50juu89QSL9QkUVcRY
```

Using `ghc-pkg describe text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh`, we then determined the `text` comes from `~/.ghc`, installed manually by cabal.

```
$ nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1d7f90cba209511ff156914e9c3ee4d638aeeabd.tar.gz -p 'ghc.withPackages (p: with p; [ text turtle ])' --command "ghc-pkg describe text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh"
name: text
version: 1.2.2.2
id: text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
key: text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
[...]
abi: 0aa0698ad18318409865ff815ecb12ce
trusted: False
import-dirs: /home/jtojnar/.cabal/lib/x86_64-linux-ghc-8.0.2/text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
library-dirs: /home/jtojnar/.cabal/lib/x86_64-linux-ghc-8.0.2/text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
dynamic-library-dirs: /home/jtojnar/.cabal/lib/x86_64-linux-ghc-8.0.2
data-dir: /home/jtojnar/.cabal/share/x86_64-linux-ghc-8.0.2/text-1.2.2.2
hs-libraries: HStext-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh
depends:
    array-0.5.1.1 base-4.9.1.0 binary-0.8.3.0 deepseq-1.4.2.0
    ghc-prim-0.5.0.0 bytestring-0.10.8.1 integer-gmp-1.0.0.1
haddock-interfaces: /home/jtojnar/.cabal/share/doc/x86_64-linux-ghc-8.0.2/text-1.2.2.2/html/text.haddock
haddock-html: /home/jtojnar/.cabal/share/doc/x86_64-linux-ghc-8.0.2/text-1.2.2.2/html
pkgroot: "/home/jtojnar/.ghc/x86_64-linux-8.0.2"
---
name: text
version: 1.2.2.2
id: text-1.2.2.2-1cn50juu89QSL9QkUVcRY
key: text-1.2.2.2-1cn50juu89QSL9QkUVcRY
[...]
abi: 6b449f6b70049a509a23df610859b3d8
trusted: False
import-dirs: /nix/store/b1fdxv2gwnswri0za4a68yrbhxxpn8bw-text-1.2.2.2/lib/ghc-8.0.2/text-1.2.2.2
library-dirs: /nix/store/b1fdxv2gwnswri0za4a68yrbhxxpn8bw-text-1.2.2.2/lib/ghc-8.0.2/text-1.2.2.2
dynamic-library-dirs: /nix/store/b1fdxv2gwnswri0za4a68yrbhxxpn8bw-text-1.2.2.2/lib/ghc-8.0.2/x86_64-linux-ghc-8.0.2
data-dir: /nix/store/b1fdxv2gwnswri0za4a68yrbhxxpn8bw-text-1.2.2.2/share/x86_64-linux-ghc-8.0.2/text-1.2.2.2
hs-libraries: HStext-1.2.2.2-1cn50juu89QSL9QkUVcRY
depends:
    array-0.5.1.1 base-4.9.1.0 binary-0.8.3.0 bytestring-0.10.8.1
    deepseq-1.4.2.0 ghc-prim-0.5.0.0 integer-gmp-1.0.0.1
haddock-interfaces: /nix/store/prprdlfawd5f480ax1qlci2xjls1fwmx-text-1.2.2.2-doc/share/doc/html/text.haddock
haddock-html: /nix/store/prprdlfawd5f480ax1qlci2xjls1fwmx-text-1.2.2.2-doc/share/doc/html
pkgroot: "/nix/store/7axh7ilfypgpcbr6z7cn1pxmc2i0kzdh-ghc-8.0.2-with-packages/lib/ghc-8.0.2"
```

Removing the local haskell directories fixed the problem.
