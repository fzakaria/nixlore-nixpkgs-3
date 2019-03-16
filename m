From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can no longer build GHC with Musl
Date: Sat, 16 Mar 2019 09:11:21 +0000
Message-ID: <57238.c473513922@nixpkgs.nixlore.dev>
In-Reply-To: <57238@nixpkgs.nixlore.dev>
References: <57238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57238#issuecomment-473513922
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@albertov, I just noticed that you are trying build a completely static system with
```
$ nix-build '<nixpkgs>' -A pkgsMusl.haskell.compiler.ghc822Binary --no-out-link
```
instead of cross-compiling using musl, where you would use, say, `nix-build -A pkgsCross.musl64.hello`. The latter would not try to build a *static* GHC, but use the normal GHC to build static executables.

Is that what you intended?
