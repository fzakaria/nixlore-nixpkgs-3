From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Mon, 15 Oct 2018 03:12:51 +0000
Message-ID: <47901.c429695670@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-429695670
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: my test build built `ghc843` in a few hours, and made it through large parts of `haskellPackages`. `tls` dies on some tests, but many major packages are fine, e.g., `lens`.

There is definitely something odd going on with `-j` leaking through during the configure build phase or something, but these issues can be addressed once Hydra gets through a `ghc843` build. I'll open a new PR to enable parallel builds on GHC to make that happen.

Thanks to @ElvishJerricco for pointing out that GHC's build system doesn't use `-j` when it's bootstrapping itself.
