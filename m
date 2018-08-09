From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Thu, 09 Aug 2018 19:46:08 +0000
Message-ID: <44482.c411874790@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-411874790
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it shouldn't be in the critical path for the other jobs, but wouldn't it be worth setting up a new Hydra job for `haskellPackages` on `aarch64`? Given the really slow GHC build time, it should really be cached. Also, one advantage of the fix is that it will only consume 1 build core, so it shouldn't too adversely impact other `aarch64` jobs.
