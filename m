From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Export haskellSrc2nix, hackage2nix. Prefer local builds. Name arg optional.
Date: Sun, 05 Feb 2017 21:53:58 +0000
Message-ID: <22471.c277552807@nixpkgs.nixlore.dev>
In-Reply-To: <22471@nixpkgs.nixlore.dev>
References: <22471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22471#issuecomment-277552807
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can take a stab at those changes, if you care to share your concerns with me.

The most important improvement is that I want to get rid of the dependency on the `all-cabal-hashes` repository. Instead of downloading all Cabal and JSON files for all versions of all Hackage packages at once, I'd rather download that *one* particular Cabal and JSON file that is needed to run `cabal2nix`. I'm not sure whether it's possible to pull that off, but it would be great if it were.

Another issue is that the `cabal2nix` binary used by these derivations is `pkgs.cabal2nix`, which has dependencies on stuff that we don't need in this context, like `nix-prefetch-scripts`, and I'd like to see a different `cabal2nix` used here that has a smaller closure. Maybe there should be a `cabal2nix-mini` or something.
