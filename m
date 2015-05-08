From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcjs: properly wrap binaries in environment
Date: Fri, 08 May 2015 15:56:30 +0000
Message-ID: <7734.c100279874@nixpkgs.nixlore.dev>
In-Reply-To: <7734@nixpkgs.nixlore.dev>
References: <7734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7734#issuecomment-100279874
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added another commit to set the `NIX_GHCJS_*` env vars in the `env` helper, so now this works too:
``` bash
nix-shell -E '((import <nixpkgs> {}).haskell-ng.packages.ghcjs.reflex.env)'
```
