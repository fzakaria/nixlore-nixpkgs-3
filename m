From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-opencv: fix build and #47595
Date: Tue, 13 Nov 2018 13:59:20 +0000
Message-ID: <50192.c438275165@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192#issuecomment-438275165
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now I understand what is going on. Thank you!

I modified `cabal2nix` in https://github.com/NixOS/cabal2nix/commit/1b0c0c3a24b48f7cd89f9c7558498d3ffd356d0f and merged (a slightly modified version of) this PR into `haskell-updates` as 7fee1034ef7. These changes allow me to build `opencv` and will be merged into `master` in a minute. I could not build `opencv-extra`, however, because `ghc` crashed trying to compile this code. The result may depend on the exact version of the compiler that's being used, though. I'm inclined to just ignore this issue.

On a side note, it might be a good idea to open a ticket with upstream to make sure that they are aware that their test suite does not compile.
