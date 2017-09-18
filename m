From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Mon, 18 Sep 2017 06:28:46 +0000
Message-ID: <29506.c330137534@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330137534
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're pretty much confined to how Travis works. As soon as a commit is pushed to a either a branch or an open PR, it starts a 50 minute timer that we get to build something. Travis basically sets these rules and we have to follow them. One thing you can do, though, is set up Travis for your Nixpkgs fork and get better response times because Travis sets quotas per-repo.

https://blog.travis-ci.com/2013-08-21-abort-mission-cancel-running-builds/ says it's possible via their console client.
Something like the following should be possible I think but I just skipped over their API and don't have any experience with Travis. (https://docs.travis-ci.com/api/#builds)

- A new commit is pushed as PR and it is checked if there are already waiting PR builds
- If so the job isn't gonna be created but stored in unknownPlaceQueue (The question is where)
  If there is another build in unknownPlaceQueue with the same PR number the old one is replaced by the new one.
- The next time a push comes in the check releases/starts the oldest PRs from the unknownPlaceQueue till there is one waiting PR build on Travis

This is very rough but should be sufficient to get the idea.

Update:

Ok that's exactly what Auto Cancellation is doing. Thanks for activating it. :+1:
