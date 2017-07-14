From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stable upstream branch?
Date: Fri, 14 Jul 2017 13:55:38 +0000
Message-ID: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Just me again with another git workflow question :-).

I am interested in maintaining my own long-lived production branch of nixpkgs (#27312). I am looking for the most suitable upstream branch to pull changes from.

The most obvious branch is `master`. The downside is that this is the unstable branch, and I would actually value stability more than having the very latest version of each package.

The alternative that I see is the latest release branch like `release-17.03`. This seems to contain the software that I want to use. However, if I base my branch on `release-17.03` now then I am not sure how I will be able to upgrade to `17.09` and `18.03` ... in the future. Seems like each release branch is a dead-end upstream i.e. the next release branch will be cut from `master` and have a completely separate git history to the previous release branch.

Is that correct?

Assuming it is...

This would make it a challenge to merge new releases back into older ones. The cherry-picked changes would all conflict with the upstream versions. For example when I do `git checkout release-17.03 && git merge master` I see ~300 conflicts ([gist](https://gist.github.com/lukego/f66757556820bb314ad0d765bedf1c7b)) and would not be able to resolve those myself.

So... You know the old saying: The reasonable man adapts himself to the world; the unreasonable one persists in trying to adapt the world to himself.

The reasonable for me to do is to base my branch on the unstable `master` branch because that is the only long-lived branch available upstream. This way I can always merge with git. The catch is that I am running the unstable branch and presumably have more chance of breakage from a merge.

The unreasonable thing to do would be to suggest this git workflow for nixpkgs:

- There are two main upstream branches, `master` and `stable`.
- New work is based on `master` and merges there.
- Fixes to existing work are based on `stable` and merged both there and also to master.
- Release is made by merging master into stable.

This way a user can make a checkout of either the `stable` branch or the `master` branch and keep on pulling from it indefinitely. That is - the branch will never become a dead-end and require a rebase (which would not be an option for long-lived branches downstream.)

Sorry to confuse if I have misread the situation!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27385
