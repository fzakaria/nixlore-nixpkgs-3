From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: add pkg-config aliases
Date: Sat, 25 Aug 2018 18:39:57 +0000
Message-ID: <45257.c415988607@nixpkgs.nixlore.dev>
In-Reply-To: <45257@nixpkgs.nixlore.dev>
References: <45257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45257#issuecomment-415988607
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, tests (built sage and tested it and its openblas-using dependencies) succeed. Upstream doesn't include it since it would conflict with other blas implementations providing the same pkgconfig files. Since nix's pkgconfig files are not system-wide, I think there is no issue here. A problem would only occur if a package depends on two blas implementations *and* depends on the `blas.pc` file. In that case, it would be a simple matter of which blas implementation appears first in `PKG_CONFIG_PATH` (so probably which one appears first in `buildInputs`.

So in summary I think this can't hurt. I'll merge this tomorrow if nobody complains.
