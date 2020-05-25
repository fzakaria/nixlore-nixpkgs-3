From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: increase parallelism on aarch64
Date: Mon, 25 May 2020 07:19:45 +0000
Message-ID: <78347.c633420186@nixpkgs.nixlore.dev>
In-Reply-To: <78347@nixpkgs.nixlore.dev>
References: <78347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347#issuecomment-633420186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as: no.  Taking lots of time does often cause failures and that's easier to handle by manual restarts on stable branch due to having much fewer ghc rebuilds, but the difference is in ghc version which blows size over our limit.  See this ticket: https://github.com/NixOS/nixpkgs/issues/66277

Even on unstable/master you can still use binaries for lower version of ghc: https://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.ghc865.aarch64-linux (but basically no haskellPackages with it are in cache, I think, due to not being default version anymore)
