From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken due to lens >= 4.12
Date: Thu, 23 Jul 2015 17:34:23 +0000
Message-ID: <8948.c124176160@nixpkgs.nixlore.dev>
In-Reply-To: <8948@nixpkgs.nixlore.dev>
References: <8948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8948#issuecomment-124176160
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we prevent ghcjs from becoming broken by another Hackage package update?

We can't. Or rather: we _can_, but it requires a significant manual effort to keep `ghcjs` building in the presence of a breaking update. Personally, I cannot do it. If someone else is willing to dedicate their spare time to this effort, then I'd be all for it, of course. All that is necessary is to configure the necessary extra versions in https://github.com/NixOS/cabal2nix/blob/master/src/hackage2nix.hs#L298 so that we can build an old version of the offending package and then to add an override that passes the old version to `ghcjs` rather than the latest one. Furthermore, all that cruft needs to be removed again after a `ghcjs` update arrives that works fine with the respective latest version.
