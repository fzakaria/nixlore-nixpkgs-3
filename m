From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 13:46:59 +0000
Message-ID: <20012.c257297385@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257297385
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Well my point is that because `callHackage` _always_ pulls down a new version of all-cabal-hashes, the dependency closure for _any_ derivation that uses `callHackage` is non-deterministic. Although in practice it works out fine for builds (because it all ends up being the same anyway), to `nix` it appears non-deterministic which makes nixops do more work than necessary.
