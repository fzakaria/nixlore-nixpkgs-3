From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Fri, 23 Feb 2018 05:25:10 +0000
Message-ID: <34576.c367913475@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-367913475
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisecting on `nix-build -E 'with import ./. {}; (racket.override { inherit stdenv; }).overrideDerivation (drv: rec { name = "racket-${version}"; version = "6.9"; src = fetchurl { url = "http://mirror.racket-lang.org/installers/${version}/${name}-src.tgz"; sha256 = "1cd218ee2ba1dc683de858a866c6666eb72a11adee8d1df6cdd59c5c5a47b714"; }; })'`

... as 6.9 breaks in the same place on a recent nixpkgs, but built back in August. Supplying the unmodified stdenv fixes the gcc breakage.
