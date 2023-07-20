From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 11:22:12 +0000
Message-ID: <49862.c1643745499@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1643745499
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt well, for `builtins.fetch*` functions, yes, this will produce a different output, given that this PR does not try to patch nix.
But, nix-store optimization will hardlink the contents of the results, so the only problem is that switching from `builtins.fetch*` to `pkgs.fetch*` will cause a rebuild for affected derivations. (And if content-addressed store will gain traction, it won't be an issue at all.)

But how much would be affected? Given that `builtins.fetch*` are mostly used out-of-tree to fetch Nixpkgs and related nix source files, and using them in Nixpkgs is strongly discouraged, since they can't be used in restricted eval environments, the answer: is basically nothing.

In short, if you are not out of tree, you should be using this, and so you won't be affected, if you are out-of-tree and are affected, just fetch Nixpkgs with `bultins.fetch*`, import it, and use this infra instead.
