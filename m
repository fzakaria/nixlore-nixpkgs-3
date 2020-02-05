From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: use qt5's mkDerivation
Date: Wed, 05 Feb 2020 13:21:16 +0000
Message-ID: <74381.c582404179@nixpkgs.nixlore.dev>
In-Reply-To: <74381@nixpkgs.nixlore.dev>
References: <74381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74381#issuecomment-582404179
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer `rstudioWrapper` is a package that is to `rstudio` as `rWrapper` is to `R`: it sets `R_LIBS_SITE`. This appears to be necessary if you want to use R packages installed with Nixpkgs (through `rstudioWrapper.override = { packages = [ ... ]; }`.

`rstudioWrapper` uses `rstudio`.
