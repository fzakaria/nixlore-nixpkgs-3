From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Sat, 07 Mar 2020 02:44:11 +0000
Message-ID: <81125.c596037322@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-596037322
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build cabal2nix

@GrahamcOfBorg build cabal2nix-unwrapped

------------------------------------------

@madjar The `haskell-updates` branch recently updated, so I rebased this PR again.

I've also tested this with the command:

```
$ nix-build -E 'with import ./. {}; haskellPackages.callHackageDirect { pkg = "pretty-simple"; ver = "3.2.2.0"; sha256 = "197fmg7j97x6fibzshmqc5h6mbrk7fl3ss5kqy8x8qyd23ai3rpc"; } {}'
```

As far as I could tell, it looks like it didn't have to pull in a bunch of language runtimes, so it worked as expected.
