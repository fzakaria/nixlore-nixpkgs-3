From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Mon, 10 Jul 2017 23:40:27 +0000
Message-ID: <27174.c314280182@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-314280182
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not in builder, but in expression (I put example in one of comments above)

The problem with this approach is:
The package being built will refer to the intermediate expression, which cannot be garbage collected. The `.dev` outputs and symlink farms are very big, so we do not want to retain them at runtime. (I know, symlink farms seem lightweight, but until I removed them, KDE had ~100MB of symlinks.)

In the immediate term:
I believe we can check for `IN_NIX_SHELL` and fall back to using `mktemp -d` in the `qtbase` setup hook if it is being run from `nix-shell`. In this case, I think the principle of "don't litter in $PWD" overrides the principle "be totally predictable".

Long term, I think the only solution which solves all our problems is to fix Qt so it does not reference the temporary paths.

> you was approved this (current) approach in #20856 and specifically, because $PWD/__nix__qt5__ replace random paths with more predictabe (/tmp/$derivation path is always same now)

It is... probable... that I did not understand what I was agreeing to. 😺
Sorry for the churn. ☹️
