From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Wed, 09 Dec 2015 21:09:56 +0000
Message-ID: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following while building the `rPackages.maps` package

> ...
> trying http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   837  100   837    0     0   3772      0 --:--:-- --:--:-- --:--:--  3839
> output path ‘/home/nixbld/store/ghjjncf8rzpynfkgx79y82nkll5r18k1-maps_2.3-11.tar.gz’ should have sha256 hash ‘0752dh646bngw726941p0xd3p9chxlg4mdyns3jc23h68w7da0kc’, instead has ‘102rw6gw1mrbr00s8b1bnz2yh2nqk411qdhs6kncs6scalixjb5p’
> cannot build derivation ‘/home/nixbld/store/n9b91lxx8lzf3k5rqjvd965bw581ssy9-r-maps-2.3-11.drv’: 1 dependencies couldn't be built
> error: build of ‘/home/nixbld/store/n9b91lxx8lzf3k5rqjvd965bw581ssy9-r-maps-2.3-11.drv’ failed

Looking at the mirror in a website reveals that there is no _maps_2.3-11.tar.gz_ under just _contrib_ and manually downloading the path with curl gives you back a basic html page (which I can't seem to include here as a quote as markdown doesn't escape all the html for me).

> $ curl http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz
> ... bunch of html ...

I believe what is suppose to happen is it should realize the download failed and next try the _contrib/00Archive/maps_ directory.  I'm guessing something is wrong with this mirror in that it isn't returning an appropriate error?

Thanks!  -Tyson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11584
