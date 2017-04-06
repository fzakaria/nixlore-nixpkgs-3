From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Thu, 06 Apr 2017 00:57:52 +0000
Message-ID: <23614.c292039144@nixpkgs.nixlore.dev>
In-Reply-To: <23614@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#issuecomment-292039144
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks hyperlinking Cabal, likely slows down builds (have to fire up a node instance to run Setup!), and, most seriously, breaks builds using `hsc2hs` (https://github.com/ghcjs/ghcjs/blob/8c30beb939dadcb949b922856735080699d1d986/src-bin/Hsc2Hs.hs#L23-L27). We could fix the latter by using `ghcjs`'s `hcs2hs` wrapper, but it's not clear to me why this change was desirable in the first place and I'd much rather go back to using `ghc` to compile `Setup. @ljli, @peti, thoughts? Why was this change valuable?
