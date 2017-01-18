From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Wed, 18 Jan 2017 19:17:15 +0000
Message-ID: <21955.c273572247@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-273572247
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. The derivation seems to roll its own rewrite using `./preload.c`, rather than `NIX_REDIRECTS`. That's for the `c3pldrv` executable, and I can't tell yet if CUPS is always calling that or if it tries to load shared objects directly. I'll see if I can get anywhere with `NIX_REDIRECTS` though.
