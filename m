From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Mon, 15 Oct 2018 03:14:06 +0000
Message-ID: <47901.c429695832@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-429695832
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I forgot that it does a `ghc --make` during the setup of some internal build process tool (`ghc-cabal` I think). I don't know for sure that it does `-jN` in that process, but it sounds like it does. I'm guessing the `-j`'s near the end are probably the test suite.
