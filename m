From: "Witiko" <Witiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Sat, 17 Feb 2018 00:15:46 +0000
Message-ID: <35028.c366395343@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366395343
X-GitHub-Login: Witiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure I completely understand the report, but to me the issue seems to be the following:
1. Fontconfig is used by XeLaTeX to translate the `TeX Gyre Pagella` font name to the full pathname. On Debian 9, this works:
    ```
    $ fc-list | grep -F texgyrepagella
    /usr/share/texmf/fonts/opentype/public/tex-gyre-math/texgyrepagella-math.otf: TeX Gyre Pagella Math:style=Regular
    /usr/share/texmf/fonts/opentype/public/tex-gyre/texgyrepagella-bolditalic.otf: TeX Gyre Pagella:style=Bold Italic
    /usr/share/texmf/fonts/opentype/public/tex-gyre/texgyrepagella-italic.otf: TeX Gyre Pagella:style=Italic
    /usr/share/texmf/fonts/opentype/public/tex-gyre/texgyrepagella-regular.otf: TeX Gyre Pagella:style=Regular
    /usr/share/texmf/fonts/opentype/public/tex-gyre/texgyrepagella-bold.otf: TeX Gyre Pagella:style=Bold
    ```
    because Debian's TeX Live package includes Fontconfig mappings:
    ```
    $ grep tex /etc/fonts/conf.d/*
    /etc/fonts/conf.d/65-fonts-lmodern.conf: <dir>/usr/share/texmf/fonts/opentype/public/lm</dir>
    /etc/fonts/conf.d/65-fonts-lmodern.conf: <dir>/usr/share/texmf/fonts/opentype/public/lm-math</dir>
    /etc/fonts/conf.d/65-fonts-texgyre.conf: <dir>/usr/share/texmf/fonts/opentype/public/tex-gyre</dir>
    /etc/fonts/conf.d/65-fonts-texgyre.conf: <dir>/usr/share/texmf/fonts/opentype/public/tex-gyre-math</dir>
    ```
    I suppose that you lack these mappings. I can make future versions of `fithesis` robust against this by manually loading the TeX Gyre Pagella OpenType files by file name and not rely on Fontconfig.
2. Since the file name (`texgyrepagella-math.otf`) rather than font name is specified, Fontconfig is not invoked and the font is loaded directly from the TeX Live installation.

For more information on the font loader, please refer to sections 1.1 and 1.2 of the [fontspec package manual](http://mirrors.ctan.org/macros/latex/contrib/fontspec/fontspec.pdf).
