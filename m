From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:35:34 +0000
Message-ID: <28228.c322069041@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322069041
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually find the argument about overlays being annoying to compose quite convincing. If it were easy to compose them then the mozilla overlay could just do that, but since we're pre-nixpkgs we can't provide an nice library function. So I guess it's somewhat nice to be able to distribute a list of overlays as well.

This is not actually true, because we can already use `super`, but this far from being easy to understand.

> However, that's an argument for allowing files that are lists of overlays in overlays, I don't think it's necessarily an argument for not having overlays.nix. overlays.nix is still the only thing that gives you complete control over what overlays are used, and what order they're applied in. Anything that uses the directory sacrifices that.

As I mention, my issue is that they are both controlled with the file system, and every program can mutate it without approval.  Having one way being added which takes precedence over the other will lead to weird errors, which after installing an overlay, a user will not see the previously installed overlays.

This, alone, leads to either merging them or have exclusively only one of them.

Then, the idea of <nixpkgs-overlays>, was to be able to replace one directory by another. Merging overlay.nix with the overlay directory implies that the promise of <nixpkgs-overlays> no longer hold.

Thus, we should accept one (x)or the other, but not both.
