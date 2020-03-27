From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikit-build: fix test bug on python3.8
Date: Fri, 27 Mar 2020 22:00:05 +0000
Message-ID: <83526.c605333060@nixpkgs.nixlore.dev>
In-Reply-To: <83526@nixpkgs.nixlore.dev>
References: <83526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83526#issuecomment-605333060
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thoughts on target branch?

It should target `master`, as you've done here, and then once merged to master send a PR to `release-20.03` that has run `git cherry-pick -x <commit>` for the commit(s) you'd like to backport (or ask a maintainer to do this step).

If the build were idiosyncratically broken on the 20.03 branch only, then it'd make sense to send just to 20.03; but in this case we have real fixes we'd like to get to master, and then backport afterwards.

If the PR change were going to cause hundreds of package rebuilds, we'd send it to `staging`, which batches the rebuild-the-world PRs together to avoid excessive binary churn on `master`.
