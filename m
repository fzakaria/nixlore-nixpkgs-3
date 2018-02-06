From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Tue, 06 Feb 2018 03:18:13 +0000
Message-ID: <34576.c363297810@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-363297810
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisecting on `nix-build -E 'with import ./. {}; (racket.override { inherit stdenv; }).overrideDerivation (drv: { NIX_LDFLAGS = "-framework CoreFoundation"; buildInputs = drv.buildInputs ++ [ darwin.apple_sdk.frameworks.CoreFoundation ]; })'`.
