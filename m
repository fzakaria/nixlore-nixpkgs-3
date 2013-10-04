From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge NixOS into Nixpkgs
Date: Fri, 04 Oct 2013 11:24:32 +0000
Message-ID: <1041.c25692143@nixpkgs.nixlore.dev>
In-Reply-To: <1041@nixpkgs.nixlore.dev>
References: <1041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1041#issuecomment-25692143
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me.
Will this be combined with the upcoming stable release?

Eelco Dolstra notifications@github.com writes:

> I'd like to merge the NixOS tree into the Nixpkgs repository, as has
> been discussed a few times in the past.  The reasons for merging them
> are:
> - Changes in Nixpkgs often require a change in NixOS and vice
>   versa. With separate repositories, this means you need to do two
>   commits, which is not atomic and creates the possibility of trees
>   being out of sync with each other.
> - Branches in Nixpkgs often require corresponding branches in
>   NixOS. For instance, a Nixpkgs branch like multiple-outputs requires a
>   branch in NixOS because it changes the structure of some packages.
> - Issue tracking: it's often unclear whether an issue should be
>   reported in the NixOS or Nixpkgs issue tracker, and often the fix is
>   in the other repository.
> - The NixOS version is currently a 2-tuple of Git hashes. Merging
>   NixOS and Nixpkgs allows the NixOS version to be identified using a
>   single Git hash.
>
> There are also downsides to merging:
> - It makes the Nixpkgs tree a bit bigger, which may be slightly
>   annoying for people who only use Nixpkgs and not NixOS.
> - It makes it harder to build a NixOS tree against a different Nixpkgs
>   tree. But given the tight coupling between these trees, that doesn't
>   work very well in practice anyway. OTOH, it becomes much easier to use
>   multiple Nixpkgs trees in a NixOps deployment (since there are no more
>   <nixpkgs>` references).
>
> I did a test merge, available here:
> https://github.com/edolstra/nixpkgs/tree/merge-test. It imports
> nixos/master as a subdirectory "nixos" in the root directory of
> Nixpkgs (keeping all history). While I was at it, I also renamed
> pkgs/lib to lib because it never really made sense to have it in pkgs.
>
> Note that GitHub unfortunately doesn't show history across renames,
> but "git log --follow" does (and GitHub's "blame" also works fine).
>
> ---
>
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/1041
