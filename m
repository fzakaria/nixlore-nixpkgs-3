From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 15:38:07 +0000
Message-ID: <27385.c315391725@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315391725
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this for an idea to construct a `stable` branch that always has exactly the content of the latest release branch (when sync'd) but includes the history of all past releases too.

Based on a trick: we want the _history_ of every release branch but we only want the _content_ of the latest one. So we want to merge (say) `release-16.09` and `release-17.03` and get a merge commit that has both as parents but has exactly the content of `release-17.03` (not even checking for conflicts because we assume each change made in the old release was already made in the new one too.)

Git _almost_ supports this out of the box: see [stack overflow question](https://stackoverflow.com/questions/4911794/git-command-for-making-one-branch-like-another/4912267#4912267). Basically when `release-17.09` is created we will want to run `git merge -s theirs release-17.09` to overwrite the contents of our branch with the new release while still keeping all the histories. The only catch is that `--theirs` doesn't exist and has to be emulated with `--ours` on a temp branch.

Here is a proof of concept shell script to bootstrap the initial copy of the stable branch (done only once):

```shell
# Create branch 'stable' with the contents of the latest release
# branch and the history of all the previous release branches.
git checkout -B stable release-17.03
for release in 13.10 14.04 14.12 15.09 16.03 16.09; do
    git merge -m "Merge release $release into stable" \
        -s ours origin/release-${release}
done
```

This creates a branch that merges all existing releases:

```
$ git log --oneline -5
980c53f Merge release 16.09 into stable
f5d1d7d Merge release 15.09 into stable
4107d00 Merge release 14.12 into stable
8528ffd Merge release 14.04 into stable
5fd63a0 Merge release 13.10 into stable
```

and includes all the commits from those branches:

```
$ git log HEAD..origin/release-13.10
$
```

and is identical to the latest release branch:

```
$ git diff stable origin/release-17.03
$
```

So - now we have a stable branch with the past available. If you have a branch based on an old release, e.g. 13.10, you should be able to upgrade that by pulling from this branch - and only resolve conflicts directly related to changes that you made downstream.

Going forward we could maintain this branch by (a) merging from the latest release branch regularly and (b) each time a new release is made we use the stackoverflow trick above to adopt its content while preserving our history.

Cool, huh?

I pushed the branch to [lukego/stable](https://github.com/lukego/nixpkgs/tree/stable) in case anybody wants to take a peek and help decide whether this is something that should be maintained for realz.
