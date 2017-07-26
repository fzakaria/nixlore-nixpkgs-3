From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Wed, 26 Jul 2017 13:00:19 +0000
Message-ID: <27196.c318045833@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-318045833
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti & @cleverca22: I think there is some miscommunication going on here. 

a) `hasDataDir` is now set by cabal2nix, so the generic builder default is `false`. Good.
b) `hasDocDir` is also default `false`, but it's never really set. @peti can we also detect that in cabal2nix or should be just turn it off for `ghcjs` and leave it on by default?
