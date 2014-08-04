From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Mon, 04 Aug 2014 15:01:12 +0000
Message-ID: <3220.c51071605@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-51071605
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some experimenting: `cabal-install` offers `-j` flags for both the `build` and `test` sub-commands. We don't use cabal-install to drive the build, though, we compile `Setup.hs`, and those executables don't support a `-j` flag, even with GHC 7.8.3.

Unless I missed something terribly obvious, there is no way for us to specifiy `-j<n>` at the moment.
