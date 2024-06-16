From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 16 Jun 2024 23:37:13 +0000
Message-ID: <41340.c2171935644@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-2171935644
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround for https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-2171931982 that is to set

```
__propagatePkgConfigDepends = false;
```

which is from

https://github.com/NixOS/nixpkgs/blob/63b875e099c14114b0dfdb21401a04de62903222/pkgs/development/haskell-modules/generic-builder.nix#L123-L132

That existing is to some extent my fault:

* https://github.com/haskell/cabal/issues/8455
