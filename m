From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Sun, 14 Oct 2018 21:47:07 +0000
Message-ID: <47901.c429666010@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-429666010
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in the other thread, I'm not sure that GHC itself needs to be built with `enableParallelBuilding = false;`, as the GHC bug only seems to pertain to `ghc -j`, which is not used when building GHC. GHC just uses `make`. Enabling parallel building for GHC itself could help with the timeout issues the job has had, though I have no idea what's causing the `make[1]: fork: Resource temporarily unavailable` error.
