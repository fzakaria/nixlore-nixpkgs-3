From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.rpy2 doesn't install correctly
Date: Fri, 11 Nov 2016 11:05:40 +0000
Message-ID: <16485.c259934677@nixpkgs.nixlore.dev>
In-Reply-To: <16485@nixpkgs.nixlore.dev>
References: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-259934677
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a lot of variations. First, rpy2 uses the R embedding API which spawns with `--vanilla` by default (which ignores `R_LIBS`, `R_SITE_LIBS` etc, see [1]) so I removed that. Even after that the embedding library isn't picking up the libraries. I think with enough `strace`ing someone can figure this out but I don't have enough time as running R is just a hobby.

[1]

> The command-line option --vanilla implies --no-site-file, --no-init-file, --no-environ and (except for R CMD) --no-restore

from https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
