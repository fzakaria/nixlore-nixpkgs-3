From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: Armenian hyphenation (loadhyph-hy.tex) is missing
Date: Tue, 01 Oct 2019 13:14:16 +0000
Message-ID: <70175.c537030344@nixpkgs.nixlore.dev>
In-Reply-To: <70175@nixpkgs.nixlore.dev>
References: <70175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70175#issuecomment-537030344
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so here is another data point:
```
› nix build '(let tl = (import <nixpkgs> {}).texlive; in tl.combine { inherit (tl) scheme-basic hyphen-english; })'
› cd result/share/texmf/tex/generic
› cat config/language.dat | grep 'loadhyph-'
ukenglish loadhyph-en-gb.tex
usenglishmax loadhyph-en-us.tex
› ls hyph-utf8/loadhyph
loadhyph-en-gb.tex loadhyph-en-us.tex
```
```
› nix build '(let tl = (import <nixpkgs> {}).texlive; in tl.combine { inherit (tl) scheme-basic hyphen-armenian; })'
› cat config/language.dat | grep 'loadhyph-'
armenian loadhyph-hy.tex
› ls hyph-utf8/loadhyph
ls: hyph-utf8/loadhyph: No such file or directory
```
So, looks like it is the `hyphen-armenian` package indeed that does something wrong.
