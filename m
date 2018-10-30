From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable parallel building of GHC on aarch64.
Date: Tue, 30 Oct 2018 02:26:16 +0000
Message-ID: <48446.c434148737@nixpkgs.nixlore.dev>
In-Reply-To: <48446@nixpkgs.nixlore.dev>
References: <48446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48446#issuecomment-434148737
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess Wait... The log of that failed build ends the same way as a successful build... Is it possible something irrelevant is hanging for hours? It is **not** exhibiting the panic caused by `-j`. There is no panic message in that log. @TravisWhitaker so I don't think this is due to `enableParallelBuilding` (again, `-j` should only be used in building `ghc-cabal`, and maybe some test suites).

EDIT:

> As I wrote in the GHC bug report, a common failure mode is a threaded Haskell program hanging forever, waiting on a futex. Perhaps this is the culprit?

It can't be because then we wouldn't be getting to the installPhase, let alone the fixupPhase.
