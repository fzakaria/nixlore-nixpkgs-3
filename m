From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: setupCompilerEnvironmentPhase doesn't recognize internal libraries
Date: Tue, 02 Jan 2018 12:42:57 +0000
Message-ID: <33149.c354758929@nixpkgs.nixlore.dev>
In-Reply-To: <33149@nixpkgs.nixlore.dev>
References: <33149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33149#issuecomment-354758929
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem on macOS is that it assumes there will only be on `.conf` file.  However `haddock-library-1.4.4` has an internal sub library (a version of attoparsec) and so it has two `.conf` files.

```
~/nixpkgs$ ls `nix-build -A haskellPackages.haddock-library_1_4_4`/lib/ghc-8.2.2/package.conf.d 
haddock-library-1.4.4-BXedb9tEAJEKpUW5xu3aRK-attoparsec.conf haddock-library-1.4.4-G8iPfxLjJ1KJncaQAcQooZ.conf
```

The simplest fix might be to change [the expression here](https://github.com/NixOS/nixpkgs/blob/016aa581a757d468e35a03c6f8a3a0309af95e31/pkgs/development/haskell-modules/generic-builder.nix#L246) from:

```
grep dynamic-library-dirs "$packageConfDir/"*|awk '{print $2}'
```
to:
```
grep dynamic-library-dirs "$packageConfDir/"*|awk '{print $2}'|sort -u
```

CC @peti
