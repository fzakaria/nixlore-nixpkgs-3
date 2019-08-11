From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppclean: 2018-05-12 -> 0.13
Date: Sun, 11 Aug 2019 16:18:07 +0000
Message-ID: <66373.c520240767@nixpkgs.nixlore.dev>
In-Reply-To: <66373@nixpkgs.nixlore.dev>
References: <66373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66373#issuecomment-520240767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nthorne you don't need access to NixOS:master, this PR is merging a branch you control into a branch from NixOS. So just edit the branch you made the PR from to see the changes reflected here.

The changes you want to squash the commits:
```
# start from current cppclean_0_13 branch
git reset HEAD^^^ --soft      # pop off last 3 commits, move changes to staged
git commit --amend --no-edit  # take staged changes, and add them to previous commit (which would be the first one you did)
git push <fork repo> cppclean_0_13 --force # force is needed because you're "changing history"
```
if you need to do more significant git history changes, something like `git rebase -i ` will be really helpful, good example on how to use interactive rebase is [here](https://hackernoon.com/beginners-guide-to-interactive-rebasing-346a3f9c3a6d)
