From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Sun, 17 Sep 2017 22:44:02 +0000
Message-ID: <29506.c330099332@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330099332
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to add a delay to the start of the travis-ci PR run because it seems many people including me commit something and a few minutes later realize that there still needs to be done something and force push again

We're pretty much confined to how Travis works. As soon as a commit is pushed to a either a branch or an open PR, it starts a 50 minute timer that we get to build something. Travis basically sets these rules and we have to follow them. One thing you can do, though, is set up Travis for your Nixpkgs fork and get better response times because Travis sets quotas per-repo.

**Update:**

I don't know who has admin permissions on Travis but turning this on might be a little helpful:

> Auto Cancellation allows you to only run builds for the latest commits in the queue. This setting can be applied to builds for Branch builds and Pull Request builds separately. Builds will only be canceled if they are waiting to run, allowing for any running jobs to finish.

**Update 2:**

You can have a look at Travis CI status:

https://www.traviscistatus.com/

It looks like they have a system-wide backlog recently. Ideally, we could switch back to 'container-based' builds because those have almost 0 backlog, but see discussion on #24200 on why that has its own downsides.
