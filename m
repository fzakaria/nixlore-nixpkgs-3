From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Thu, 10 Jan 2019 01:51:56 +0000
Message-ID: <50939.c452940323@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-452940323
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see in output of `git log --pretty=fuller` the offending commit has you as committer (somehow you re-committed it, probably during rebase). You should have been able to fix this with `git rebase -i`. The solution is still the same: `GIT_SEQUENCE_EDITOR="sed -i -e 1d" git rebase -i HEAD~3` should do the trick right now.
