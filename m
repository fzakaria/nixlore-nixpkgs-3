From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Sun, 15 Jul 2012 15:55:15 +0000
Message-ID: <49.c6992599@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-6992599
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I create `default.nix` with cabal2nix and add lambdabot to `haskell-packages.nix`.

```
$ nix-build -A haskellPackages.lambdabot --show-trace
error: while evaluating the function at `/home/dmalikov/git/nixpkgs-fork/pkgs/top-level/haskell-packages.nix:67:36':
while evaluating the function at `/home/dmalikov/git/nixpkgs-fork/pkgs/top-level/haskell-defaults.nix:125:74':
while evaluating the function at `/home/dmalikov/git/nixpkgs-fork/pkgs/lib/customisation.nix:98:35':
while evaluating the function at `/home/dmalikov/git/nixpkgs-fork/pkgs/lib/customisation.nix:59:24':
while evaluating the builtin function `isAttrs':
function at `/home/dmalikov/git/nixpkgs-fork/pkgs/development/libraries/haskell/lambdabot/default.nix:1:1' called without required argument `brainfuck'
```

What is `isAttr`? Where `brainfuck` coming from?
