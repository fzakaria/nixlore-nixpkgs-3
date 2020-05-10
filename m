From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudd: init at 3.0.0
Date: Sun, 10 May 2020 21:07:48 +0000
Message-ID: <87538.c626389881@nixpkgs.nixlore.dev>
In-Reply-To: <87538@nixpkgs.nixlore.dev>
References: <87538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87538#issuecomment-626389881
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 

```
nix-build -E 'let pkgs = (import ./. { config = { allowBroken = true; }; }); in pkgs.haskell.packages.ghc8101.cudd.override { cudd = pkgs.cudd; }'
```

succeeds with this patch.
