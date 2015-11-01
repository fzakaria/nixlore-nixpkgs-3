From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.10.3 (and later) don't compile on NixOS
Date: Sun, 01 Nov 2015 20:39:09 +0000
Message-ID: <10752.c152861589@nixpkgs.nixlore.dev>
In-Reply-To: <10752@nixpkgs.nixlore.dev>
References: <10752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10752#issuecomment-152861589
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I think I got it...
```
$ nix-shell '<nixpkgs>' -A haskell.packages.ghcHEAD.ghc -I nixpkgs=~/nixpkgs
```
