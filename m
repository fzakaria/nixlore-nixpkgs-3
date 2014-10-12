From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sun, 12 Oct 2014 15:20:29 +0000
Message-ID: <4476.c58804422@nixpkgs.nixlore.dev>
In-Reply-To: <4476@nixpkgs.nixlore.dev>
References: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476#issuecomment-58804422
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, thank you so much for your help and your patience! I'm really trying to think of a way to provide a minimally intrusive patch, but at the same time I don't want to duplicate haskell-defaults.nix and especially not haskell-packages.nix.

That current patch is just defining the changes to the current code base that I would need to provide a concrete use case.

I think there are two things we have to distinguish in the use case that will follow.
The one thing are the changes related to the new wrapper around GHC, that is ghc/wrapper.nix and ghc/with-packages.nix. With the changes suggested in that PR it would be possible to have the current and the new wrapper/with-packages at the same time, and only activate the new wrapper/with-packages step by step for more GHC versions.

The other thing is integrating Haste/GHCJS. Based on the current PR, Haste/GHCJS can be more or less handled like an additional version of GHC. E.g. Haste would provide its own wrapper.nix/with-packages.nix/cabal.nix, but would work on the Haskell packages in haskell-packages.nix the same way as GHC does.

So I don't really know what to do. I can provide a patch that only hooks into pkgs/top-level/all-packages.nix, but duplicates haskell-packages.nix and haskell-defaults.nix. Or to provide a use case, I can merge the current PR together with the new GHC wrapper or the Haste integration, more or less resulting in one of the earlier PR that were closed already due to their size.
The only third option I see so far would be to work through one patch at a time. What do you think? Which one do you prefer?
