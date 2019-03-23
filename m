From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: TEXMFLOCAL should not point to TEXMFDIST
Date: Sat, 23 Mar 2019 00:53:30 +0000
Message-ID: <58026.c475825057@nixpkgs.nixlore.dev>
In-Reply-To: <58026@nixpkgs.nixlore.dev>
References: <58026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58026#issuecomment-475825057
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated your override. I see that you sneak the original updmap.cnf, then add your font to it and regenerate the mappings which go to share/texmf-var. At the same time our texlive setup just reuses prebuilt maps provided by `texlive.updmap-map` (for pdftex), individual font packages and others and those are installed into share/texmf which happens to be also pointed by TEXMFLOCAL. I also now discover that the line
https://github.com/NixOS/nixpkgs/blob/19030473ba07f23483fc84db11b92131d0c03f39/pkgs/tools/typesetting/tex/texlive/combine.nix#L218
does nothing for us.

Your change makes sense to me. Makes me wonder if we could do better. For example, *not* deleting `share/texmf/web2c/updmap.cnf` should not hurt anything. I could not find any way to automatically scan for new entries for updmap.cnf. The Gentoo documentation mentions [1] concatenating it from /etc/texmf/updmap.d.

[1] https://wiki.gentoo.org/wiki/Project:TeX/Tex_Live_Migration_Guide#updmap.cfg
