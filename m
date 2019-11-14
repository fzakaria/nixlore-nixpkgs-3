From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Thu, 14 Nov 2019 11:58:15 +0000
Message-ID: <73261.c553856350@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#issuecomment-553856350
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything against having the `hooks` from `PostProcess.hs` in a file in Nixpkgs, and patch `cabal2nix` with that contents so we can avoid having to sync with another repo?

It's not just that one module. That kind of Nixpkgs-specific know-how is hard-coded all throughout `cabal2nix`. We'd have to put pretty much all of `cabal2nix` into Nixpkgs, and that doesn't feel like a good solution.
