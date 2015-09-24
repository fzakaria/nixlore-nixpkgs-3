From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Thu, 24 Sep 2015 20:09:06 +0000
Message-ID: <10043.c143035865@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143035865
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would start by trying to patch `elpy` (checkout its repo to disk at
the required revision, edit the files there, do `git diff > elpy.patch`,
and add that `patches = [ /path/to/repo/elpy.patch ]`; with this you
won't need to fix sha256 hash after every single change) so that it
would ask for the newer versions of the required packages. Then I would
check that it actually works and, in case it it isn't, I would duplicate
the required packages in `emacs-packages.nix` with the required versions
one by one, starting with those whose versions are most different from
the required ones, until it starts working as expected. Then I would put
that `elpy.patch` into nixpkgs or rewrite it as a `patchPhase` directly
into the expression.
