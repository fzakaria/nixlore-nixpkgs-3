From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript bump
Date: Tue, 03 Mar 2015 10:31:49 +0000
Message-ID: <6637.c76921829@nixpkgs.nixlore.dev>
In-Reply-To: <6637@nixpkgs.nixlore.dev>
References: <6637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6637#issuecomment-76921829
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we have the latest version of purescript as `haskell-ng.packages.ghc784.purescript` already.

GHC 7.8.4 cannot compile it, though, because the package depends on the latest version of `transformers`. That is a core library of GHC, so it cannnot be updated. Upstream should probably use `transformers-compat` instead.
