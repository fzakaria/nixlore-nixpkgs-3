From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix closure size on OSX
Date: Wed, 14 Jun 2017 13:40:46 +0000
Message-ID: <26550.c308434338@nixpkgs.nixlore.dev>
In-Reply-To: <26550@nixpkgs.nixlore.dev>
References: <26550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26550#issuecomment-308434338
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when cabal auto-generates the Paths_warp[1] module, it creates a bindir variable, pointing to `${warp}/bin/`, which lands in the `${warp}/lib/ghc-8.0.2/warp-3.2.11.2/Paths_warp.hi`

using [2] i can then see
```
  bindir :: FilePath
  {- Unfolding: (unpackCString#
                   "/nix/store/6i6bs80l129d6mlij6zdd63m1gydgfxw-warp-3.2.11.2/bin"#) -}
```

but under linux, when dead-code elimination is working, that path vanishes from the final `${purescript}/bin/purs` binary

[1] https://github.com/yesodweb/wai/blob/master/warp/warp.cabal#L102
[2] https://ghc.haskell.org/trac/ghc/wiki/Commentary/Compiler/IfaceFiles
