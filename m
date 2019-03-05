From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Tue, 05 Mar 2019 01:37:35 +0000
Message-ID: <56860.c469499146@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-469499146
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suspect the problem is caused by ghci not obeying `NIX_LDFLAGS` and it may need some cc-wrapper like changes done to the ghc wrappers
though i wonder why ghci fails, but ghc (for building with cabal) works
