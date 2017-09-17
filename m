From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Sun, 17 Sep 2017 19:47:26 +0000
Message-ID: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis has a frustrating habit of wanting to merge PRs into master. This is
fine when Nixpkgs is working 100% but that means that when master is failing
the PR is also failing (even though the PR author has literally no control over
master). This is a solution that I think will work out better for everybody.

First, ```nox-review pr``` has a new option called ```--no-merge```  that will mean that
nox-review won’t try to merge PRs into master. Note that Nox was updated in
94400c0. To prevent Travis from breaking, please verify that this is in
nixpkgs-unstable. You can verify with,

```sh
rev=$(git ls-remote https://github.com/nixos/nixpkgs-channels refs/heads/nixpkgs-unstable | awk '{print $1}')
if git merge-base --is-ancestor 94400c0 $rev; then
  echo ok to merge
else
  echo do not merge
fi
```

Second, the Travis CI script will now check out the HEAD commit of the PR (which
the author can actually change) instead of the MERGE commit.

Together, these changes should mean that PR authors are only responsible for
their own HEADs. This may solve some potential problems but also means PR
authors should start carrying about what is actually in HEAD. Basically, you
should branching off of a working version of Nixpkgs. This should probably be a
commit of something that has gone through Hydra testing like ```nixpkgs-17.09-darwin``` or
```nixos-17.09```. At the very least you should branch off of nixpkgs-unstable unless
you absolutely need something that has been touched since then! (in that case
just branch off of the latest working commit). Basic idea, do NOT blindly branch
off of nixpkgs/master!

This is a preliminary note I’ve made that should probably be included somewhere.
I’ll probably make a mailing list request. Note to PR authors:

> For Travis CI to succeed, you need to pay attention to what Nixpkgs commit you
branched off of. Because Nixpkgs is huge, Travis CI needs the binary cache to be
available, so you need to make sure your base commit has entered the binary
cache. It is recommended that you use nixpkgs-unstable or nixos-unstable as a
base.

The following commands will set this up for you,

```shell
git remote add https://github.com/nixos/nixpkgs-channels nixpkgs-channels
git fetch nixpkgs-channels nixpkgs-unstable
```

and to create a new branch,
```shell
git checkout -b YOUR_BRANCH_NAME nixpkgs-channels/nixpkgs-unstable
```

or if you have already create a branch,
```shell
git rebase nixpkgs-channels/nixpkgs-unstable
```

> Make sure you still merge into nixpkgs master! If there are merge conflicts with
master, you will still need to resolve them.

Testing for Travis is always difficult so I really can't know how well this works until this PR is opened.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29506
base-commit: e1372646aa0fe6e7232b395bd650047bcf81b831
