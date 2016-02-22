From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github PRs: utilize nixpkgs-lint
Date: Mon, 22 Feb 2016 18:25:30 +0000
Message-ID: <11265.c187306004@nixpkgs.nixlore.dev>
In-Reply-To: <11265@nixpkgs.nixlore.dev>
References: <11265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11265#issuecomment-187306004
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have lint running on every PR on my personal build server. I've been working to leave feedback on PRs when I notice it reporting a degradation, but it is a bit tricky to detect which package(s) were changed and if the change was for a good / worse. Right now I have it with a diff (a bit hacky...):

``` sh
#!/bin/sh

set -eux

git fetch origin

# $upstream is `master` or `release-15.09`, the branch being merged in to
git checkout "origin/$upstream"


nixpkgs-lint -f . > lint-from-target-branch

git merge "$current_branch"
nixpkgs-lint -f . > lint-from-pr

diff lint-from-target-branch lint-from-pr
```

If there is a good way to determine which packages need to be run against, I'd be happy to improve it and more readily leave feedback.
