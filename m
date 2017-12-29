From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 18:53:19 +0000
Message-ID: <33158.c354485791@nixpkgs.nixlore.dev>
In-Reply-To: <33158@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#issuecomment-354485791
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I have to duplicate all of the logic in generic.nix, and keep them up to date. I would strongly prefer my original approach of just re-exporting this information in passthru, or the approach of this PR to share the logic. I expect doing otherwise to cause eventual divergence, hopefully that will be caught quickly by me but most likely will be caught by a developer who is not a nix expert and will, at best, expend several of their (and, eventually, my) hours and some of their goodwill toward nix-based development environments to fix the issue. I do not understand why neither of the solutions I proposed that would keep things in sync is acceptable.

That being said, if you insist I'll push a version of this without the changes to generic-builder.nix.
