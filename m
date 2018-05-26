From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] coreutils: fix tests failing on f2fs
Date: Sat, 26 May 2018 09:15:48 +0000
Message-ID: <40719.c392248904@nixpkgs.nixlore.dev>
In-Reply-To: <40719@nixpkgs.nixlore.dev>
References: <40719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40719#issuecomment-392248904
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, `git rebase` applies all commits since the common ancestor of both branches on top of (here) `upstream/master`. If the branches have diverged by more than your own changes, you end up with unwanted commits. To avoid that, use `git rebase --onto upstream/master start master` and specify the starting point of your changes (direct ancestor of your first own commit) in `start` . See the detailed explanation in `man git-rebase`. It is also recommended to use a separate branch for each pull request, not `master` from your fork.
