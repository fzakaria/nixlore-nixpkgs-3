From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Thu, 09 Aug 2018 21:10:08 +0000
Message-ID: <44482.c411898208@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-411898208
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Maybe I didn't explain myself clearly. What I am proposing is to create a new jobset, one that no other jobsets are dependent on, that builds `haskellPackages` on `aarch64`. If no other jobs are dependent on it, and it only consumes a couple of cores (because of the limited parallelism of `aarch64` Haskell jobs), then it should not adversely affect other jobsets, no?

*edit* Additionally, this new jobset could be made lower priority, run less often, etc.
