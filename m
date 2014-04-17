From: "bergmark" <bergmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Thu, 17 Apr 2014 15:09:44 +0000
Message-ID: <2294.c40724720@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-40724720
X-GitHub-Login: bergmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason they are separate packages is because if you write a fay package and put fay in your `build-depends` you will pull in the dependency on base which will cause name clashes with fay's Prelude etc when type checking.

We use a heuristic (ie. ugly hack) to determine where fay package sources are located based on fay's installation directory. This works for standard cabal setups but a lot of distros trying to re-package fay has had this problem. We can't solve this by using Paths modules since fay would then need a reverse dependency on all fay packages.

Is this a new problem for nix? This part of Fay hasn't changed since we split out fay-base over a year ago so either it's always been broken or there has been some change in where nix installs things.

Passing `--package-conf` probably won't help, but using `--base-path` might.

This might improve with Cabal 1.20, but for now either use `--base-path` or patch fay so you can configure a custom `resolvePackage` function.
