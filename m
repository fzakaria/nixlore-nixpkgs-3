From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Mon, 15 May 2017 07:43:21 +0000
Message-ID: <25717.c301400471@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-301400471
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is difficult to fix. `cabal2nix` downloads the source code of those packages it needs to convert so that it can determine the hash of the given package. Now, we use the `nix-prefetch-xxx` scripts to do that, because these tools have the added benefit of inserting these downloads into the store, therefore they don't need to be downloaded again when the generated Nix expression is eventually built.

The downside is, of course, that these programs don't work without a functioning Nix installation.

If we would like to make sure that `cabal2nix` can do these things without Nix, then we'd have to implement the appropriate downloaders ourselves and add them to the executable, so that it works stand-alone. Of course, this would also lose the neat caching feature.

Personally, I fee that it's reasonable to assume that someone running `cabal2nix` has a working Nix installation, so I'm not particularly motivated to make that change. Also, I want to spend my time hacking on this tool worrying about how to map Cabal to Nix. I'd rather not spend my time worrying about how to download remote code archives and repos using half a dozen VCS systems.

Anyhow, these are my 2 cents. I'm not sure how other see this?

Maybe the answer is to document the need for `NIX_REMOTE="daemon"` somewhere?
