From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 15:37:24 +0000
Message-ID: <445.c40381015@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40381015
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically with a Make implementation that runs each command as a derivation and recursive nix we might be able to get a more general and better-grounded version of ccache (and distcc). In the mean time though, it's not going to happen.

I'd rather not trade a demonstrated 10% increase for a theoretically possible 10x one. If you can show an actual implemented solution that has real performance gains but depends on bit-perfect determinism, fine. Until then, if we can't make PGO deterministic then users who need determinism will have to have a separate stdenv IMO.
