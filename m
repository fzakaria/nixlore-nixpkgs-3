From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sequoia fails at checkPhase
Date: Fri, 24 Jan 2020 20:55:48 +0000
Message-ID: <70646.c578298329@nixpkgs.nixlore.dev>
In-Reply-To: <70646@nixpkgs.nixlore.dev>
References: <70646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-578298329
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe repackaging sequoia with crate2nix could be an option?

@erictapen I'm not sure I have enough time to have a good view on this. What's most important about `sequoia` specifically, is the fact we use upstream's `Makefile` to install many other files that should be part of the package's output - files such as `.so` libraries, ZSH/Bash completion files and headers. So I'm not sure how will this go together with the `crate2nix` approach.
