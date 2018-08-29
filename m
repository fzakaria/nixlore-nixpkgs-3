From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 14:08:07 +0000
Message-ID: <45727.c416966945@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-416966945
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the mention! Let me also mention @Ericson2314, @shlevy, @matthewbauer as common users of the attribute in question (via `git log -p -S meta.available`).

1) Note that `meta.available` wasn't designed for this use in the first place, it was designed for NixOS/nix#1771.

In https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369465393 I wrote about

>  Now I'm experimenting with `meta.supported` that only checks the platforms

And `meta.supported` is not in nixpkgs.

2) I agree that the current use of `meta.available` might be problematic for porting to new platforms when you might want to keep packages marked broken while still having everything in the common nixpkgs, but I don't think we should just duplicate meta.platforms of those packages everywhere (i.e. "But encapsulation!" argument).

Since there's a demand now, let's just implement `meta.supported`.

I propose you to copy the thing in the change to pkgs/tools/filesystems/ceph/generic.nix in this PR to `meta` in make-derivation.nix and then do `s/meta.available/meta.supported/` treewide. That should work.

(Also, `x.meta.available or false` must be just `x.meta.available` (same for `supported`) as those attributes should always be available, it's a bug that has to be fixed if it doesn't always work.)

3) So, specifically:

- I completely agree with `allowBroken` and "user or Darwin trying to port to RISC-V" arguments, but this would be fixed with `meta.supported`, not by replicating partially evaluated versions of `meta.supported` everywhere.

- For `allowUnsupportedSystem` I think you should just add new platform to the package in question, but then mark packages `broken` on said platforms if you so desire. So that use case should be fixed with `meta.supported` too.

- `allowUnfree`, too, would be fixed, but I kinda liked the side-effect of the old way: if you didn't have `allowUnfree` set, everything that could be built without unfree deps would be built without them. Arguably, that's not a good feature, though. (And I'm not sure anything actually uses it yet, I think that's unlikely.) Having those things just fail to evaluate is better for debugging.
