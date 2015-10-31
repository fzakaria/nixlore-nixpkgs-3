From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: R: add needed inputs and flags
Date: Sat, 31 Oct 2015 08:35:52 +0000
Message-ID: <10623.c152715537@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-152715537
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @pikajude I finally checked from the R manual https://cran.r-project.org/doc/manuals/r-release/R-admin.html#OS-X

Flags --with-aqua and --enable-R-framework are enabled by default and are only required for building the R.app, so IMHO the default could be identical to linux build without those (and we can have R.app later if we get it to build).

tcl/tk would be nice, but I couldn't get R to build with it on OS X

After disabling aqua with --without-aqua R didn't segfault for me anymore and I also got it working with jupyter.
