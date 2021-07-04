From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 04 Jul 2021 15:42:56 +0000
Message-ID: <43795.c873613930@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-873613930
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sank my weekend into this, and disentangled the 3 problems that made this tough, with upcoming solutions:

1. **GHC bootstrap binaries segfault on musl** ([link](https://github.com/NixOS/nixpkgs/issues/118731))
2. ```check_match: Assertion `version->filename == NULL``` error via mismatching versions of `ncurses` in GHC bindists ([link](https://github.com/NixOS/nixpkgs/issues/85924))
3. **`ghc-8.6.5-binary.nix` compilation fails with `recompile with -fPIE`** ([link](https://github.com/NixOS/nixpkgs/issues/129247#issuecomment-873612621))

Full writeup with more links: #129247 

The path is now clear to get musl-based GHC building again, and thus static executables updated to current nixpkgs / GHC 8.10.
