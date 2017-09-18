From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Mon, 18 Sep 2017 02:51:01 +0000
Message-ID: <29506.c330117229@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330117229
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I typically work against unstable to have as much already compiled as possible. Then I rebase against master and push that or alternatively cherry-pick the commits if rebase fails.

I don't think you really need to rebase on master unless there's a merge conflict (which GitHub should tell you). But, this will give you probably the best experience with Travis CI right now because the different between the PR's HEAD commit and the merged commit will not be that much. A problem arises when we get backlogs in Travis and master has changed so much since you originally rebased. Travis CI will always use the latest merge commit and it's extremely unlikely for that to be in binary cache (even on the best days we have ~24 hour delay in channel releases, see https://howoldis.herokuapp.com).

> I was under the impression that that was the "Best Practice (tm)".

I'm really not sure if there is a best practice yet, but we probably should have one. I'd suspect almost everyone just bases off of master which I would say is a bad practice.
