From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive add custom .sty file
Date: Wed, 23 Dec 2015 06:54:57 +0000
Message-ID: <11893.c166815748@nixpkgs.nixlore.dev>
In-Reply-To: <11893@nixpkgs.nixlore.dev>
References: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893#issuecomment-166815748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cp custom.sty $out/share/texmf-nix/tex/latex

You tried a different path than `texlive.combine` uses. You need `$out/tex/latex` directly to use it that way; I believe it should work fine after that change. `$TEXINPUTS` is probably another valid way, but I don't know if the resulting search sequence is equivalent to this or not.

Note: `texlive.bin.core` is included by `texlive.combine` automatically (EDIT: but you are allowed to filter it out).
