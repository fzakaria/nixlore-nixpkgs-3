From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sat, 28 May 2022 10:54:45 +0000
Message-ID: <8567.c1140237191@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1140237191
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# The current state of the issue as I see it

## Problems/Use-cases

-   Execute git commands on the source tree (i.e. `ls-files`)
-   Query information about the state of the git repo (i.e. which commit `HEAD` is) using git
-   Query info using libgit

## Solutions

-   Fake git binary that "implements" the required commands through other means
-   Record important git info in the fetcher and "replay" it later. "replay" can be as simple as `cat` ing a .gitrevision or a fake git binary that replays pre-recorded outputs
-   Fetch source without .git and make our own git repo out of it
-   Exclude .git from hash

## Discussion

A custom fake git binary can handle "simple" cases and is easy to set up but might need info to be present at eval time.

Recording + replaying git info is not trivial but could be presented with a simple UI and be very effective.

Making our own git repo might sound like a good idea at first but it *falsifies* some information (i.e. where `HEAD` is) and probably won't be deterministic either. A format change due to a git update could easily cause differences. It could be possible to produce a deterministic tree by stripping down a git repo to the simplest form (i.e. unpack all objects) but that still sounds fragile and wasteful space-wise.

Excluding .git from the hash and "trusting" it to be deterministic for any (reasonable) interacton isn't a terrible idea IMO but would need to add complexity and special cases to Nix itself which I don't think we should do.

## Closing thoughts

Record+replay can be complex implementation-wise but it's the most promising solution IMO. If we can manage to patch libgit it would solve all known use-cases of `leaveDotGit` I think. Finding all the git info the build process needs is also trivial: Simply use a wrapper script that records all commands into a file.

Manually implemented fake git commands are also a good solution but since we need record+replay anyways, that would likely be simpler to use and wouldn't have the potential for mismatches.

@pmahoney already implemented a solution to record+replay in <https://github.com/NixOS/nixpkgs/pull/10652>. It was closed because the PR doesn't address libgit which I think is a bit short-sighted as it does solve all other cases.
I think we should polish up that implementation and use it for cases it can cover. I'd leave fooling libgit to a separate issue.
