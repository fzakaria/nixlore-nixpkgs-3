From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Speed up cross callHackage by using native source
Date: Wed, 02 Oct 2019 15:25:26 +0000
Message-ID: <70192.c537545767@nixpkgs.nixlore.dev>
In-Reply-To: <70192@nixpkgs.nixlore.dev>
References: <70192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70192#issuecomment-537545767
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Thanks for upstreaming this type of stuff!

I tried testing this locally and it appears to work:

```console
$ nix-build -E 'with (import ./. {}); haskellPackages.hackage2nix "lens" "4.17.1"'
...
/nix/store/0kvij1wikr9lklz7ac3rh6wqh6sb6s5b-cabal2nix-lens-4.17.1
$ cat /nix/store/0kvij1wikr9lklz7ac3rh6wqh6sb6s5b-cabal2nix-lens-4.17.1/default.nix
...
```

The generated `default.nix` file looks good to me.

-------------------------------------------------------------------------

However, I'm not very familiar with the cross compilation support in nixpkgs (which I think is the difference between `buildPackages` and `pkgs` in this file??). I didn't actually try this with any sort of cross compilation target, so I guess I haven't _really_ tested it.  Although it makes sense that it should work, since the `cabal2nix` we get from `buildPackages` should work the same as the `cabal2nix` we get from `pkgs`?

cc @peti
