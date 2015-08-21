From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveLatexXColor (and thus texLiveBeamer and texLiveFull) fail to build
Date: Fri, 21 Aug 2015 16:36:00 +0000
Message-ID: <9318.c133485003@nixpkgs.nixlore.dev>
In-Reply-To: <9318@nixpkgs.nixlore.dev>
References: <9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9318#issuecomment-133485003
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is a fixed-output derivation? Is it to do with things like builtins.toFile?

Also, I set useChroot = true, rebuilt, and then tried to install texLiveFull. Still a very similar looking error

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/ials9vvc3dhssi4lx9slb5wy75m80vkw-latex-beamer_3.24.orig.tar.gz.drv
  /nix/store/il4bl2ki8fb18rb45n9skj280xjb0ds2-texlive-latex-xcolor-2007.drv
  /nix/store/9lywa8my9hm6wykrh8a19rr6x4fz9scw-pgf_3.0.0.tds.zip.drv
  /nix/store/qmiq71xbxwawkrpydd0mvw9nwq1zciad-pgf-3.00.drv
  /nix/store/g7s7ngblncpd6m31ynln6f0yjnzvv247-texlive-beamer-2013.drv
  /nix/store/n1iysmh52rrbj2527b4skcv26wcxgvxk-TeXLive-linkdir.drv
  /nix/store/2r43w46izrh44l456hcxl21dh4x40rc6-system-path.drv
  /nix/store/2y8s0cidxy019xv5lzkyzzzypivjfbhs-unit-emacs.service.drv
  /nix/store/b3qz8jd5kn7lldjskw489mk4n43ksdjf-dbus-conf.drv
  /nix/store/sfrzzqb0masvk42sjb7s662z36lc0m45-user-units.drv
  /nix/store/c1n39ln41sfgx1pgpdypx3br847yc8m3-unit-dbus.service.drv
  /nix/store/ln5kcikfj7n7m76bri5mz8ppc79gqpry-unit-polkit.service.drv
  /nix/store/z83b526mz4l2ky7k0lqa15hn4b1ryyba-system-units.drv
  /nix/store/7sgfjgymil2cg8fibg0z427kdqp823wk-etc.drv
  /nix/store/6d3aqgw6km285fca24kxjpmm2dx657l4-nixos-15.08.git.a9537fb.drv
building path(s) ‘/nix/store/iwvxvrm33rwnpg8ms5ih416drb0mpvla-texlive-latex-xcolor-2007’
building path(s) ‘/nix/store/bvaxgrjrvsqnfs4ayjq6r4bm4ix2bh9z-latex-beamer_3.24.orig.tar.gz’
building path(s) ‘/nix/store/18zlgay4fwzasqffx3y2lbzjrz1szs59-pgf_3.0.0.tds.zip’
latex-xcolor-2.11/
latex-xcolor-2.11/README
latex-xcolor-2.11/xcolor.dtx
latex-xcolor-2.11/xcolor.ins
latex-xcolor-2.11/xcolor.pdf
latex-xcolor-2.11/ChangeLog
latex-xcolor-2.11/xcolor2.pdf
/nix/store/47sfpm2qclpqvrzijizimk4md1739b1b-gcc-wrapper-4.9.3
/nix/store/anfl8bvg327y2cb3813d75966k5mwyd3-texlive-core-2014
This is pdfTeX, Version 3.14159265-2.6-1.40.15 (TeX Live 2015/dev) (preloaded format=latex)
 restricted \write18 enabled.

kpathsea: Running mktexfmt latex.fmt

trying ftp://ftp.au.debian.org/debian/pool/main/l/latex-beamer/latex-beamer_3.24.orig.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying http://downloads.sourceforge.net/project/pgf/pgf/version%203.0.0/pgf_3.0.0.tds.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   363    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
I can't find the format file `latex.fmt'!
builder for ‘/nix/store/il4bl2ki8fb18rb45n9skj280xjb0ds2-texlive-latex-xcolor-2007.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/n1iysmh52rrbj2527b4skcv26wcxgvxk-TeXLive-linkdir.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2r43w46izrh44l456hcxl21dh4x40rc6-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6d3aqgw6km285fca24kxjpmm2dx657l4-nixos-15.08.git.a9537fb.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6d3aqgw6km285fca24kxjpmm2dx657l4-nixos-15.08.git.a9537fb.drv’ failed
```

I'm on the same nixpkgs as before, with one extra unrelated commit on top (for https://github.com/NixOS/nixpkgs/pull/9383)
