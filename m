From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell installs wrong/old version of haskellPackages.containers by default
Date: Sat, 04 Nov 2017 00:21:01 +0000
Message-ID: <31214.c341857112@nixpkgs.nixlore.dev>
In-Reply-To: <31214@nixpkgs.nixlore.dev>
References: <31214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31214#issuecomment-341857112
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-repl '<nixpkgs>'
Welcome to Nix version 1.11.15. Type :? for help.
nix-repl> haskellPackages.containers
null
```
`containers` is a boot-package that is bundled into GHC, so its version cant be modified without rebuilding all of ghc
