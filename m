From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: use qt5's mkDerivation
Date: Thu, 28 Nov 2019 06:21:24 +0000
Message-ID: <74381.r324073829@nixpkgs.nixlore.dev>
In-Reply-To: <74381@nixpkgs.nixlore.dev>
References: <74381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74381#pullrequestreview-324073829
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's double wrapped, one of them isn't needed

```
#rstudio
#! /nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash -e
export PATH=$PATH${PATH:+':'}'/nix/store/64w6bxpi29xm01lnis31pii17q79inaw-gnumake-4.2.1/bin'
exec -a "$0" "/nix/store/c9qkgz4c7aivbhk0bjzgsl4vsh516p02-RStudio-1.2.1335/bin/.rstudio-wrapped"  "$@"
```

EDIT: looking at the expression, this would imply that rstudio shells out to make... is that true?
