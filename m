From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Fri, 16 Feb 2018 21:42:13 +0000
Message-ID: <35028.c366366380@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366366380
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does include OTF on CTAN: https://www.ctan.org/texarchive/fonts/tex-gyre/fonts/opentype/public/tex-gyre.

Edit: So does nixpkgs:
```ShellSession
ls (find (nix-build -E 'with import <nixpkgs> {}; texlive.combine { inherit (texlive) scheme-basic tex-gyre tex-gyre-math; }') -name opentype)/public/*
/nix/store/77iffrgw53vkwpb92lg0abzl1kc3bv6f-texlive-combined-2017/share/texmf/fonts/opentype/public/tex-gyre:
texgyreadventor-bolditalic.otf  texgyrebonum-bold.otf           texgyrecursor-bold.otf       texgyreheroscn-bolditalic.otf  texgyreheros-regular.otf       texgyreschola-bolditalic.otf  texgyretermes-bold.otf
texgyreadventor-bold.otf        texgyrebonum-italic.otf         texgyrecursor-italic.otf     texgyreheroscn-bold.otf        texgyrepagella-bolditalic.otf  texgyreschola-bold.otf        texgyretermes-italic.otf
texgyreadventor-italic.otf      texgyrebonum-regular.otf        texgyrecursor-regular.otf    texgyreheroscn-italic.otf      texgyrepagella-bold.otf        texgyreschola-italic.otf      texgyretermes-regular.otf
texgyreadventor-regular.otf     texgyrechorus-mediumitalic.otf  texgyreheros-bolditalic.otf  texgyreheroscn-regular.otf     texgyrepagella-italic.otf      texgyreschola-regular.otf
texgyrebonum-bolditalic.otf     texgyrecursor-bolditalic.otf    texgyreheros-bold.otf        texgyreheros-italic.otf        texgyrepagella-regular.otf     texgyretermes-bolditalic.otf

/nix/store/77iffrgw53vkwpb92lg0abzl1kc3bv6f-texlive-combined-2017/share/texmf/fonts/opentype/public/tex-gyre-math:
texgyrebonum-math.otf  texgyredejavu-math.otf  texgyrepagella-math.otf  texgyreschola-math.otf  texgyretermes-math.otf
```
And the font names seem to match:
```
ExifTool Version Number         : 10.60
File Name                       : texgyrepagella-regular.otf
Directory                       : /nix/store/77iffrgw53vkwpb92lg0abzl1kc3bv6f-texlive-combined-2017/share/texmf/fonts/opentype/public/tex-gyre
File Size                       : 141 kB
File Modification Date/Time     : 1970:01:01 01:00:01+01:00
File Access Date/Time           : 2018:02:16 22:43:29+01:00
File Inode Change Date/Time     : 2018:02:16 22:43:29+01:00
File Permissions                : r--r--r--
File Type                       : OTF
File Type Extension             : otf
MIME Type                       : application/x-font-otf
Copyright                       : Copyright 2006, 2009 for TeX Gyre extensions by B. Jackowski and J.M. Nowacki (on behalf of TeX users groups). This work is released under the GUST Font License --  see http://tug.org/fonts/licenses/GUST-FONT-LICENSE.txt for details.
Font Family                     : TeX Gyre Pagella
Font Subfamily                  : Regular
Font Subfamily ID               : 2.004;UKWN;TeXGyrePagella-Regular
Font Name                       : TeX Gyre Pagella
Name Table Version              : Version 2.004;PS 2.004;hotconv 1.0.49;makeotf.lib2.0.14853
PostScript Font Name            : TeXGyrePagella-Regular
Trademark                       : Please refer to the Copyright section for the font trademark attribution notices.
Copyright (en-US)               : Copyright 2006, 2009 for TeX Gyre extensions by B. Jackowski and J.M. Nowacki (on behalf of TeX users groups). This work is released under the GUST Font License --  see http://tug.org/fonts/licenses/GUST-FONT-LICENSE.txt for details.
Font Family (en-US)             : TeXGyrePagella
Font Subfamily (en-US)          : Regular
Font Subfamily ID (en-US)       : 2.004;UKWN;TeXGyrePagella-Regular
Font Name (en-US)               : TeXGyrePagella-Regular
Name Table Version (en-US)      : Version 2.004;PS 2.004;hotconv 1.0.49;makeotf.lib2.0.14853
Post Script Font Name (en-US)   : TeXGyrePagella-Regular
Trademark (en-US)               : Please refer to the Copyright section for the font trademark attribution notices.
Preferred Family (en-US)        : TeX Gyre Pagella
```
I would understand if it could not load the OTF files not in fontconfig but it can still find `texlive.tex-gyre-math`.

Maybe @Witiko will know something more? https://github.com/Witiko/fithesis3/commit/79ce60c883a770a83efb07e43e654bb6fb41ce50#diff-15fec5e8e22ba5674ee44b51beba6c3aR176
