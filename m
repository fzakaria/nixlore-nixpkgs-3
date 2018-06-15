From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: All boot libraries get added to pkgdb
Date: Fri, 15 Jun 2018 13:23:54 +0000
Message-ID: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe, this issue was introduced in #40996.

The essence of the issue is that when `setupHaskellDepends` is non-empty [this code](https://github.com/NixOS/nixpkgs/blob/95a8cb3ade1ad0e2649f0f3128e90c53964af5e1/pkgs/development/haskell-modules/generic-builder.nix#L281) kicks in and, unfortunately, `ghc` is sitting in `pkgsBuildBuild`. Its `package.conf.d` directory has configs for all boot libraries and they all get copied, resulting essentially in all those boot libraries being added to the pkgdb when this was not intended.

One way to get around this would be to fix #39646 (sorry that I bring this up! 🤷‍♂️). Another would be to be more careful when copying things from `pkgsBuildBuild` and make sure to iterate only over Haskell dependencies (well, since `ghc` is a Haskell package as well, it is not that easy to tell the difference).

@angerman @Ericson2314 @peti (most likely this affects stackage2nix as well, so @4e6 FYI)

--------------

Now some motivation. I discovered this while debugging strange version conflicts in a package built with [nixage](https://github.com/kirelagin/nixage) (product placement!). In my specific case the problem was the following:

1. One of the boot packages is overridden with a newer version.
2. When you do this, you have to override all boot packages depending on it so that they see the new version. I work this around by overriding them with the same versions that are shipped with ghc, but take them from Hackage.
3. Those boot packages from point 2 end up being added to the pkgdb twice: first from `ghc`, second from my override.
4. Now there are two instances of the same package in pkgdb with equal version. I don’t know how Cabal chooses which one to use, but in my case it is choosing the one that comes with `ghc`, meaning that it will depend on the boot version of the package from point 1, which eventually leads to an error, because everyone else uses the newer version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42069
