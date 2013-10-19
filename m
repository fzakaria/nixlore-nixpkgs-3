From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LaTeX update broke texinfo support
Date: Sat, 19 Oct 2013 10:35:10 +0000
Message-ID: <1093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1093
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the LaTeX update 776adb5704262ecc884fc2d003988ffb23f4df0a broke texinfo support. The following error message now shows up in http://hydra.cryp.to/build/18389/log/raw, after the commit:

```
Generating dvi... (env LANG= LC_MESSAGES= LC_ALL= LANGUAGE= texi2dvi -t @finalout  "/tmp/nix-build-autoconf-archive-tarball-v2013.06.09-38-ga6dc414.drv-0/git-export/doc/autoconf-archive.texi")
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

In earlier builds, this worked just fine, i.e. here: http://hydra.cryp.to/build/17221/log/raw.

(Cc: @7c6f434c)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1093
