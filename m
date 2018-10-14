From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Sun, 14 Oct 2018 21:41:42 +0000
Message-ID: <44482.c429665653@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-429665653
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, 

I'm sorry for the confusion. I first made this PR in early August. It languished and by the time I revisited the issue in my own fork, my changes had to be re-done because of changes in upstream. In the process, I forgot that I'd made this PR and made a new one here:

https://github.com/NixOS/nixpkgs/pull/47901

That was merged 10 days ago and that is why Hydra is now trying to build GHC on `aarch64`.

I'm going to close this PR now as it's no longer relevant. Probably the discussion about what to do with Hydra and GHC on `aarch64` should be opened as a new issue. For one thing, at least some of the builds are taking over 10 hours and are getting killed by the Hydra for taking too long. I'm not sure what the `fork: Resource temporarily unavailable` issue is or whether it's related to Hydra killing the builds, but it has nothing to do with the `-j` bug.
