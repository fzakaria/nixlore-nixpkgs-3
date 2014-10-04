From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Sat, 04 Oct 2014 19:52:46 +0000
Message-ID: <4065.c57916528@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-57916528
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468, I am sorry for taking so long to follow up to your proposed patch. The reason I needed some time to think about this is that I am thoroughly ambivalent about this patch. On one hand, I see that the changes are technically well done and that they improve real existing deficits with the GHC wrapper, so clearly I'm in favor of having them. On the other hand, I consider ghc-wrapper fundamentally broken by design, and I'd rather try to get rid of it altogether, i.e. the fact that ghc-wrapper is still being used in our build processes is a bug that should be fixed. From that point of view, I'd much rather work on getting ghc-wrapper out of the Nix infrastructure rather than add more complexity that cements its position in our build processes. I'm particularly weary of introducing a Nix-specific patch to every single version of GHC that we distribute. Personally, I don't use ghc-wrapper (and never have), so these patches add no value for me whatsoever. The patch adds value only for people who rely on a broken legacy feature. This leaves a bitter taste, IMHO.

Other parts of this PR are totally uncontroversial and super nice, like the feature to auto-generate wrapper scripts for Haskell programs and the code that writes the NIX_GHC_XXX setup into a script users can easily source. It would be nice to have those features available for the current `ghcWithPackages` wrapper in a separate PR so that we can merge them without adding more stuff that caters to ghc-wrapper.

As for the rest of the PR, I believe that the addition of Nix-specific patches to GHC itself should be done only after we've reached a consensus on the nix-dev mailing list that this is the right way to go. I wouldn't want to make that decision by myself in either direction, because this touches many different concerns and interests that no single person can represent. I hope this make sense.
