From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Sun, 28 Dec 2014 00:20:14 +0000
Message-ID: <5463.c68194421@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68194421
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These patches break a lot of the auto-generation, which means it's going to be much harder to maintain the package set with this applied. :-(

With the last few commits, this should no longer be a problem. There are a couple places where I'm using a specific git checkout (e.g. Cabal 1.22 and ghcjs-prim), but those haven't made their way to Hackage yet. As soon as they are officially released, we can let cabal2nix overwrite those expressions and everything should "just work".
