From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX update broke texinfo support
Date: Sun, 20 Oct 2013 13:57:19 +0000
Message-ID: <1093.c26673448@nixpkgs.nixlore.dev>
In-Reply-To: <1093@nixpkgs.nixlore.dev>
References: <1093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1093#issuecomment-26673448
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Save the following file as `test.texi`:

```
\input texinfo   @c -*-mode:texinfo;-*-
@comment %**start of header
@setfilename test.info
@settitle Test File
@ifclear texi2html
@paragraphindent none
@end ifclear
@comment %**end of header

Yo, this is a texinfo document that can be converted into any number of formats.

@bye
```

Then install `texLiveFull` (or a similar expression that has texinfo5 support included) and run:

```
$ texi2dvi test.texi
```

In Nixpkgs versions prior to your LaTeX update, this command generates a DVI file. After your update, it fails, saying

```
$ texi2dvi test.texi 
/nix/store/k06adx8ya5zqhch6q2wz9jylw2dwnrwx-texinfo-5.1/bin/texi2dvi: texinfo.tex appears to be broken:
This is pdfTeX, Version 3.1415926-2.5-1.40.14 (TeX Live 2013)
 restricted \write18 enabled.
entering extended mode
(./txiversion.tex
! I can't find file `texinfo.tex'.
l.1 \input texinfo.tex 
                       @bye
(Press Enter to retry, or Control-D to exit)
Please type another input file name: 
! Emergency stop.
l.1 \input texinfo.tex 
                       @bye
No pages of output.
Transcript written on txiversion.log.
/nix/store/k06adx8ya5zqhch6q2wz9jylw2dwnrwx-texinfo-5.1/bin/texi2dvi: quitting.
```
