From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Sun, 22 Jan 2017 15:49:55 +0000
Message-ID: <21801.c274338816@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-274338816
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 this happens because `alacritty` uses a git-dependency of `glutin`. Not supported (yet?) on our build infrastructure. I think this error is caused by `cargo` not downloading git repositories in a non-deterministic way.

One would need to pin that revision and provide a separate `fetchgit` to download it. Alternative would be fixing cargo to use `git archive` or something instead of just cloning the repo. 

To others: Note that the build might work on your machine if you have either a) disabled the sandbox or b) generated the hash for `dependencies` recently in which case it will fail again at some point
