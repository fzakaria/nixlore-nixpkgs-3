From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveLatexXColor (and thus texLiveBeamer and texLiveFull) fail to build
Date: Tue, 18 Aug 2015 16:26:17 +0000
Message-ID: <9318.c132266337@nixpkgs.nixlore.dev>
In-Reply-To: <9318@nixpkgs.nixlore.dev>
References: <9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9318#issuecomment-132266337
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lack of details.

The error message concerns a missing "latex.fmt" file. I've updated again to the latest unstable - the same 2c933ad hash - and tried again with texLiveFull. Here's the full output from `nixos-rebuild switch` after putting texLiveFull into the system packages list. I'm also on x86_64-linux.

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/6smrl1blzmpbc1nqiy6g5lcf3wha0ga3-X11-fonts-builder.drv
  /nix/store/43pm623pnh6hnxa03fdj6krd8vx1pdb2-X11-fonts.drv
  /nix/store/23x3b34i1h6nqikwwbkcl5vq3kc00v5j-mirrors-list.drv
  /nix/store/ials9vvc3dhssi4lx9slb5wy75m80vkw-latex-beamer_3.24.orig.tar.gz.drv
  /nix/store/il4bl2ki8fb18rb45n9skj280xjb0ds2-texlive-latex-xcolor-2007.drv
  /nix/store/9lywa8my9hm6wykrh8a19rr6x4fz9scw-pgf_3.0.0.tds.zip.drv
  /nix/store/qmiq71xbxwawkrpydd0mvw9nwq1zciad-pgf-3.00.drv
  /nix/store/g7s7ngblncpd6m31ynln6f0yjnzvv247-texlive-beamer-2013.drv
  /nix/store/n1iysmh52rrbj2527b4skcv26wcxgvxk-TeXLive-linkdir.drv
  /nix/store/mdfg5n40kdh31mvdm0s2d361vci6hnsz-system-path.drv
  /nix/store/ncfdfj41j8bbwh6kqjavbqn5j778kvrf-dbus-conf.drv
  /nix/store/14ygl0ix1hf5rzi3x8ykdkfdghh351yx-unit-dbus.service.drv
  /nix/store/39jwarc9mprjpdwyln2ccpnjazvm7fbn-unit-emacs.service.drv
  /nix/store/6rkdydhs7k0hqq4kn6rym4yivhcck8qi-stage-2-init.sh.drv
  /nix/store/gwdr4j1v582jg9zi5fkfra9n6bn15iww-unit-polkit.service.drv
  /nix/store/afwi3h5i8brj0rnfi78jhawm4hil9ymq-system-units.drv
  /nix/store/by5q4xly9sqdbav1xq621hfcqapacazv-user-units.drv
  /nix/store/q7mpzfg2k4qqv7xvgq77mvp51ppj95wb-etc.drv
  /nix/store/dbrym11bjcd45h3y5lrljnf1fd1jvri1-nixos-15.08pre67312.2c933ad.drv
these paths will be fetched (0.74 MiB download, 0.78 MiB unpacked):
  /nix/store/d4hsaaf155yl7p8p7iyf1ss3wgp1r6ms-mkfontscale-1.1.2
  /nix/store/dihnsi07m665y0m18aw89jgnmb1kmgcz-latex-xcolor_2.11.orig.tar.gz
  /nix/store/k4jklkcag4zq4xkqhkpy156mgfm34ipn-stdenv
  /nix/store/pyx5smxf36kvbgjh2zywm8dcj2iwgvrm-mkfontdir-1.0.7
fetching path ‘/nix/store/k4jklkcag4zq4xkqhkpy156mgfm34ipn-stdenv’...
fetching path ‘/nix/store/dihnsi07m665y0m18aw89jgnmb1kmgcz-latex-xcolor_2.11.orig.tar.gz’...
fetching path ‘/nix/store/d4hsaaf155yl7p8p7iyf1ss3wgp1r6ms-mkfontscale-1.1.2’...

*** Downloading ‘https://cache.nixos.org/nar/1y36a8izfnhvbzdv722iy6zczqxjls92plsng4f840zsrqr9dsc5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/k4jklkcag4zq4xkqhkpy156mgfm34ipn-stdenv’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1fmijgcbzsz6cawx94p34qdkmy17nywdx7r6lrq158h6sygniwv3.nar.bz2’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/dihnsi07m665y0m18aw89jgnmb1kmgcz-latex-xcolor_2.11.orig.tar.gz’...

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/033rinx8kak8nsz16gmb3rjqmin3jjcmhbf3qxhkai1lsjafh8mj.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/d4hsaaf155yl7p8p7iyf1ss3wgp1r6ms-mkfontscale-1.1.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  7396  100  7396    0     0  36908      0 --:--:-- --:--:-- --:--:-- 36796

building path(s) ‘/nix/store/ag0pvbn7scccw2vkn06xw5ilyab8wyvp-mirrors-list’
building path(s) ‘/nix/store/rrqvavxigjr2qmd0imm987wbwaqmisdv-stage-2-init.sh’
building path(s) ‘/nix/store/bvaxgrjrvsqnfs4ayjq6r4bm4ix2bh9z-latex-beamer_3.24.orig.tar.gz’
building path(s) ‘/nix/store/18zlgay4fwzasqffx3y2lbzjrz1szs59-pgf_3.0.0.tds.zip’

trying ftp://ftp.au.debian.org/debian/pool/main/l/latex-beamer/latex-beamer_3.24.orig.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 16636  100 16636    0     0  28512      0 --:--:-- --:--:-- --:--:-- 28535

fetching path ‘/nix/store/pyx5smxf36kvbgjh2zywm8dcj2iwgvrm-mkfontdir-1.0.7’...

*** Downloading ‘https://cache.nixos.org/nar/13b62ns79j4z03vxc9xchnqvx7sm9y55mg8as6zbpw84pf19mgip.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/pyx5smxf36kvbgjh2zywm8dcj2iwgvrm-mkfontdir-1.0.7’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 16  734k   16  122k    0     0   123k      0  0:00:05 --:--:--  0:00:05  123k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying http://downloads.sourceforge.net/project/pgf/pgf/version%203.0.0/pgf_3.0.0.tds.zip

100  3216  100  3216    0     0   2734      0  0:00:01  0:00:01 --:--:--  2737

building path(s) ‘/nix/store/d9s1i5dvcysv9yyc813jpfqmxv3gvkqw-X11-fonts-builder’
building path(s) ‘/nix/store/p1s8xg6fxgwx1f7nsbi5a631wmq9d1zy-X11-fonts’
/nix/store/47sfpm2qclpqvrzijizimk4md1739b1b-gcc-wrapper-4.9.3
/nix/store/d4hsaaf155yl7p8p7iyf1ss3wgp1r6ms-mkfontscale-1.1.2
/nix/store/pyx5smxf36kvbgjh2zywm8dcj2iwgvrm-mkfontdir-1.0.7

 55  734k   55  406k    0     0   203k      0  0:00:03  0:00:01  0:00:02  203k
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
 90  734k   90  665k    0     0   222k      0  0:00:03  0:00:02  0:00:01  222k
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
100  734k  100  734k    0     0   229k      0  0:00:03  0:00:03 --:--:--  229k

building path(s) ‘/nix/store/iwvxvrm33rwnpg8ms5ih416drb0mpvla-texlive-latex-xcolor-2007’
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
I can't find the format file `latex.fmt'!
builder for ‘/nix/store/il4bl2ki8fb18rb45n9skj280xjb0ds2-texlive-latex-xcolor-2007.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/n1iysmh52rrbj2527b4skcv26wcxgvxk-TeXLive-linkdir.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mdfg5n40kdh31mvdm0s2d361vci6hnsz-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dbrym11bjcd45h3y5lrljnf1fd1jvri1-nixos-15.08pre67312.2c933ad.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dbrym11bjcd45h3y5lrljnf1fd1jvri1-nixos-15.08pre67312.2c933ad.drv’ failed
```
