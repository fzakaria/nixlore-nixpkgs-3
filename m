From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Sun, 14 Oct 2018 19:39:09 +0000
Message-ID: <44482.c429655715@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-429655715
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, wait, the trac issue claims it's an issue with GHC's `-j`. I thought `-j` wasn't used by GHC's build system since they just use `make` and `ghc -M`. Does that bug actually affect building GHC? Maybe we can build GHC in parallel (and thus cache it) but disable parallel building of Haskell packages.
