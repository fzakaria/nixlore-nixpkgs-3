From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly build GHC 7.x and some packages in the Darwin sandbox
Date: Tue, 10 Feb 2015 21:16:26 +0000
Message-ID: <6268.c73785217@nixpkgs.nixlore.dev>
In-Reply-To: <6268@nixpkgs.nixlore.dev>
References: <6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6268#issuecomment-73785217
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I condensed commits 79d0a6f, 771438e, 4933994, afb33e5k into one and pushed them to `staging` as db4cb021c024b65c08a3791edf2d4c613e8d44d8.

I didn't merge commits 37b64b7 and 78bd05e yet, because there've been some comments about them in the reviews that I feel should be addressed first.

@copumpkin, as @bennofs said, I disabled most of the builds because rebuilding all of Hackage takes a long time. Instead, I just built important packages like `git-annex`and `pandoc` with the new compilers. The test build included some packages for _all_ active compilers, though, not just ghc 7.8.4. All I can say is that these patches have no negative affect for Linux, though, I can't run Darwin builds on my Hydra instance.
