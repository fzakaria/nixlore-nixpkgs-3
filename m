From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Correct dependencies for haskell-tools-*_0_6_0_0
Date: Sun, 09 Apr 2017 11:35:17 +0000
Message-ID: <24743.c292780382@nixpkgs.nixlore.dev>
In-Reply-To: <24743@nixpkgs.nixlore.dev>
References: <24743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24743#issuecomment-292780382
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good point. In general though, `configuration-nix` is really for things like native dependencies that aren't found without help etc and not for changing how the set of haskell packages is composed. 

I wonder if `cabal2nix` / `hackage2nix` could do a better job here though. I will investigate this later. It feels hard though, as the whole package set must be coherent so `hackage2nix` cannot just let a single binary use a different version. It *could* do it for executables though, but then it would have to generate an `overrideScope` for executables which sounds hard.

Anyway, thanks very much for the PR!
