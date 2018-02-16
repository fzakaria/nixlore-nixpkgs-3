From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Fri, 16 Feb 2018 01:04:05 +0000
Message-ID: <34822.c366114889@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-366114889
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hash you put was not the one nix received. after fixing that, I got the same error as emmanuelrosa:
```
$ nix-build fire.nix 
these derivations will be built:
  /nix/store/316q90p0ml1gy787zl2wpfbmr3g9v4ad-moz.build.drv
  /nix/store/s0qvivq2xr4hqdr2z1p22q9wd88hykwg-firefox-unwrapped-58.0.2.drv
  /nix/store/770d2ib9lnf2gmdikysjb76xbk8yi3gi-firefox-58.0.2.drv
these paths will be fetched (102.50 MiB download, 359.51 MiB unpacked):
  /nix/store/g0jkr2gskbw75qf0zqva7hsrld8vbjvf-cargo-binary-1.21.0
  /nix/store/y3492fjimaa1gdl4351b654nz4l7c0bx-rustc-binary-1.21.0
fetching path ‘/nix/store/y3492fjimaa1gdl4351b654nz4l7c0bx-rustc-binary-1.21.0’...
building path(s) ‘/nix/store/wq0i5f4jbkcz6vlcwch15liwjhp3rww6-moz.build’

*** Downloading ‘https://cache.nixos.org/nar/08xsf0wi6g15fssx9bqx8xcwkh94fb1fa16i0rkmf8nih0zhb3ik.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/y3492fjimaa1gdl4351b654nz4l7c0bx-rustc-binary-1.21.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying https://hg.mozilla.org/mozilla-central/raw-diff/b2a41379cc75/security/sandbox/linux/moz.build
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   882    0   882    0     0    410      0 --:--:--  0:00:02 --:--:--   410
100 98.7M  100 98.7M    0     0   893k      0  0:01:53  0:01:53 --:--:-- 1601k

fetching path ‘/nix/store/g0jkr2gskbw75qf0zqva7hsrld8vbjvf-cargo-binary-1.21.0’...

*** Downloading ‘https://cache.nixos.org/nar/0qy4xfbx6qdk4as38vgn6r7607k233rcsy7da2wn1pny8s9vhcvq.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/g0jkr2gskbw75qf0zqva7hsrld8vbjvf-cargo-binary-1.21.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3838k  100 3838k    0     0   905k      0  0:00:04  0:00:04 --:--:--  905k

building path(s) ‘/nix/store/anfhi7r52bn7c5g95l457pncbadg1akg-firefox-unwrapped-58.0.2’
unpacking sources
unpacking source archive /nix/store/95ybwz26lnyf9ygvm2pfr36m5dy4w71b-firefox-58.0.2.source.tar.xz
source root is firefox-58.0.2
setting SOURCE_DATE_EPOCH to timestamp 1517954713 of file firefox-58.0.2/sourcestamp.txt
patching sources
applying patch /nix/store/4irdqv3nsx8qsyg546s8l81556ff1cq5-no-buildconfig.patch
patching file docshell/base/nsAboutRedirector.cpp
patching file toolkit/content/jar.mn
applying patch /nix/store/wq0i5f4jbkcz6vlcwch15liwjhp3rww6-moz.build
patching file security/sandbox/linux/moz.build
Hunk #1 FAILED at 73.
1 out of 1 hunk FAILED -- saving rejects to file security/sandbox/linux/moz.build.rej
builder for ‘/nix/store/s0qvivq2xr4hqdr2z1p22q9wd88hykwg-firefox-unwrapped-58.0.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/770d2ib9lnf2gmdikysjb76xbk8yi3gi-firefox-58.0.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/770d2ib9lnf2gmdikysjb76xbk8yi3gi-firefox-58.0.2.drv’ failed
```
