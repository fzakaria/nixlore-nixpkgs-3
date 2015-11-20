From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to find Latex packages with the new TexLive integration in nix.
Date: Fri, 20 Nov 2015 12:40:00 +0000
Message-ID: <11170.c158387299@nixpkgs.nixlore.dev>
In-Reply-To: <11170@nixpkgs.nixlore.dev>
References: <11170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11170#issuecomment-158387299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how other TeX/Linux distributions do this. I think I actually saw one which automagically downloaded missing files during compilation (after asking for confirmation).

ATM the easiest way occurring to me is to search in ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/tlpkg/texlive.tlpdb . In `tikz.sty` case it looks like `pgf`.

Of course, having a database of produced files is an issue independent of TeX. We currently have it only for `bin/*` stuff, accessible via the `command-not-found` hook.
