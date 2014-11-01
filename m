From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Sat, 01 Nov 2014 12:30:44 +0000
Message-ID: <4752.c61366744@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-61366744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a minimal deterministic git "clone" mechanism. At least according to my test setup. The procedure is simply to remove all branches and tags not reachable from the given commit id and then run "git gc". This is deterministic even when the upstream repo gets new commits/branches/tags. I'd also like to test whether the "packedness" state of the upstream repo affects the clone. There is also "git repack"...

Trying to integrate this into fetchgit I noticed that instead of resetting HEAD back to 'rev', like I did in my test, fetchgit creates a new branch called "fetchgit". I have to read more, but it occurred to me that a build system may want to run "git branch" to see from which branch this is being built. Creating a 'fetchgit' may be a bad idea. Need to dig into the fetchgit/nix-prefetch-git implementation.
