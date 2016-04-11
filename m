From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 11 Apr 2016 22:56:52 +0000
Message-ID: <10851.c208602886@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-208602886
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 

> Here's my general overview (from user perspective - I hope @nbp can confirm I'm not mistaken):
> -  given two nixpkgs checkouts A and B, take packages A as a base

Correct.

> -  build all packages that changed in B - but skip all dependencies.

Build all packages that changed in B. Correct.
With dependencies from A.

> -  using similar logic as in `pkgs.replaceDependencies`, replace dependencies in B using A hashes

using similar logic as in `pkgs.replaceDependecnies`. Correct.
Replace dependencies in B, by replacing A hashes by the fixed-with-patch hashes.

> So we'd ship two channels, A being `stable` and B being `stable-security`.

This is one option.

I would prefer to merge both channels by putting the `stable-security` directory under the `stable` channel.  Thus, one secured nixpkgs channel will have 2 copy of nixpkgs.  The base A as of today, and in a sub-directory, the fixes B.
