From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to maintain a long-lived custom nixpkgs tree?
Date: Tue, 11 Jul 2017 20:31:02 +0000
Message-ID: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to maintain a custom nixpkgs tree to support a project of mine. I am looking for advice on the most practical and socially useful way to do this. This issue is related to #27298.

Here is what I have in mind:

1. Base packages are from a recent stable release (not bleeding edge.)
2. Newer versions of important packages are cherry-picked from master (not many, only when needed.)
3. Missing packages are developed in my tree and upstreamed asynchronously (merged into my tree without waiting for a merge onto master.)

Sounds fine, right? The bit I don't have worked out his how to asynchronously upstream the packages without making a mess. Here are the options I can see, ordered from what would be most convenient from my own perspective:

1. I periodically PR my whole tree to nixpkgs master, which will cover all the packages that I have added or updated. This would be easy for me but it would require an upstream maintainer who is willing to merge my whole tree.
2. I make each change on a topic branch which I merge into my own tree immediately and also PR to nixpkgs master for merging whenever it suits upstream. This could work in one of two ways:
    1. Upstream does a full `git merge` to accept my Git history. This should work smoothly even if I am sync'ing frequently with upstream and other people are independently hacking the code there (git will automatically merge.)
    1. Upstream does a rebase/squash/cherry-pick to replace my git history. This will require some caution: I can expect conflicts when I pull from upstream and I will have to avoid e.g. accidentally rolling back to an older version of my own code, or clobbering a change that somebody else made in the upstream repo, etc.
3. Instead of forking nixpkgs and managing changes with git, I import the standard nixpkgs and make all of my changes using nix code to do the relevant overrides, etc. This way I will not have any Git conflicts but my code will be quite disconnected from nixpkgs, and for upstreaming I would basically need to write a second version as a nixpkgs patch.

Does anybody have a recommendation based on relevant experience?

Just now my take is this:

- Option 1 would be fantastic, but I don't expect to find a willing maintainer.
- Option 2(i) would be fine too. I already work on topic branches so it is not much extra work to create two PRs.
- Option 2(ii) would be okay if I am very conservative about when I sync with upstream. Likely I would do all new packaging in my own tree and then only send a squashed PR upstream once it is very stable and I am unlikely to make more changes (because I am just not really willing to resolve conflicts the old fashioned way.) So for example I would not have send the Pharo update (#26924) yet and rather waited a few months in case I need to make more improvements.
- Option 3 is a bit of an unknown. Could be great but if so I'd hope that somebody has already done it and can show me how :)

Tips would be welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27312
