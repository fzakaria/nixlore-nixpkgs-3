From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: Armenian hyphenation (loadhyph-hy.tex) is missing
Date: Tue, 01 Oct 2019 18:39:54 +0000
Message-ID: <70175.c537172727@nixpkgs.nixlore.dev>
In-Reply-To: <70175@nixpkgs.nixlore.dev>
References: <70175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70175#issuecomment-537172727
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce on master (f349aa3e5e8a74440ea8e697777500580e9d99ee) and release-19.03 (f9206f287e75df018726cca7ce3b0e55140f1134).
```
% nix build '(let tl = (import <nixpkgs> {}).texlive; in tl.combine { inherit (tl) scheme-basic hyphen-armenian; })'
[2 built]
% cd result/share/texmf/tex/generic
% cat config/language.dat | grep 'loadhyph-'
armenian loadhyph-hy.tex
% ls hyph-utf8/loadhyph
loadhyph-hy.tex
```
