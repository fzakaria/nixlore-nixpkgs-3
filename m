From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: use qt5's mkDerivation
Date: Thu, 28 Nov 2019 10:21:02 +0000
Message-ID: <74381.c559433638@nixpkgs.nixlore.dev>
In-Reply-To: <74381@nixpkgs.nixlore.dev>
References: <74381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74381#issuecomment-559433638
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thanks, I've moved the wrapping into `qtWrapperArgs`: there's only one layer of wrapping now.

RStudio uses Make for build tooling. Building RStudio without `gnumake` in `qtWrapperArgs`, and then trying to use the Make build tools at runtime in RStudio, will error.

Oddly enough, when:
1. building RStudio _with_ `qtWrapperArgs`;
1. then copying the resulting wrapper and removing the `PATH` export; and
1. launching that custom wrapper while providing only bash in the path: `PATH=/nix/store/fa4zygrvfq77gccqiyl9kixs05nfihk1-bash-interactive-4.4-p23/bin ./custom-rstudio-wrapper`

RStudio somehow still gets `gnumake` in its path: if you open a terminal inside RStudio and `echo $PATH`, it'll show whatever you set the path to _and_ will have gnumake appended. Something like `/nix/store/fa4zygrvfq77gccqiyl9kixs05nfihk1-bash-interactive-4.4-p23/bin:/nix/store/64w6bxpi29xm01lnis31pii17q79inaw-gnumake-4.2.1/bin`. I'm not sure why that is.
