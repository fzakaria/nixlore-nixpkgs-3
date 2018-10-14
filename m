From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghcjs.doctest build failure
Date: Sun, 14 Oct 2018 20:01:49 +0000
Message-ID: <47437.c429657590@nixpkgs.nixlore.dev>
In-Reply-To: <47437@nixpkgs.nixlore.dev>
References: <47437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47437#issuecomment-429657590
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not expect to be able to use doctest with GHCJS, both because of the weirdness with the GHC API and because of the lack of `--interactive. In fact, we have `doctest = null` in reflex-platform, and `dontCheck` any derivation that uses it.
