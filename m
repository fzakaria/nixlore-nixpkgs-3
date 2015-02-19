From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler-head: fix sha256
Date: Thu, 19 Feb 2015 18:05:06 +0000
Message-ID: <6409.c75103498@nixpkgs.nixlore.dev>
In-Reply-To: <6409@nixpkgs.nixlore.dev>
References: <6409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6409#issuecomment-75103498
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those impurities should be taken care of by the make_deterministic_repo function, in combination with nix-prefetch-git, which ensures that we always are on a branch named 'fetchgit', AFAIK.

Here is the test I've run:

https://gist.github.com/bjornfor/bb96b09d4bd1a488cd01

(That script contains a copy of make_deterministic_repo from nix-prefetch-git.)

The test first creates a repo with dummy data. Then creates a clone. Then adds a bunch of commits, some tags (lightweight and annotated) and branches to the original repo. (Well, after looking at the script, it seems I've commented out the branch part. I think it was because the nix-prefetch-git script always creates a branch called 'fetchgit', so there was no point in testing various branch names.) Lastly, the test creates a second clone and compares the hash of the first and second clone.
