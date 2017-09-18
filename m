From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Mon, 18 Sep 2017 02:43:22 +0000
Message-ID: <29506.c330115882@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330115882
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would certainly be better to test with the merged changes because this will ultimately happen. The committer could have have based his PR on an old commit from master.

I guess my hope is that Hydra would catch this case (or the PR merger). We get ~50 minutes of free CPU time to evaluate a PR with Travis. We're never going to build all of Nixpkgs so let's just use it as a kind of smoke test on PRs. As a rule, aim for 0 false negatives on Travis and 0 false positives on Hydra.
