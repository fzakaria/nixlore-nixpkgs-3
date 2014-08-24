From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Sun, 24 Aug 2014 18:34:29 +0000
Message-ID: <3721.c53202467@nixpkgs.nixlore.dev>
In-Reply-To: <3721@nixpkgs.nixlore.dev>
References: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721#issuecomment-53202467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand the situation, `$GHC_PACKAGE_PATH` is used by `ghc`. If we unset it after building the package, then any package that tries to call `ghc` and expects to find all the configured 3rd-party libraries will fail. If a package calls `cabal` in during the check phase, then chances are that it does so because it wants to compile something -- in which case the absence of  `$GHC_PACKAGE_PATH` means that it will probably fail to do so.
