From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Wed, 09 Dec 2015 22:53:06 +0000
Message-ID: <11584.c163426802@nixpkgs.nixlore.dev>
In-Reply-To: <11584@nixpkgs.nixlore.dev>
References: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584#issuecomment-163426802
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 287f99badae394c38a200170a60189d74d1f52f9 from 15 days ago dropped the cran mirrors and replaced them all with the single _mran.revolutionanalytics.com/snapshot/${snapshot}_ mirror.  I guess this would explain why it is working in master but not for me on 15.09.

Out of curiosity what do you get with nix-prefetchurl on the _cran.stat.unipd.it_ mirror

> $ nix-prefetch-url http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz
>  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   837  100   837    0     0   3847      0 --:--:-- --:--:-- --:--:--  3875
> path is ‘/home/nixbld/store/c0jzzh7icc6dl64l1wd72rw15ayb3m6z-maps_2.3-11.tar.gz’
> 102rw6gw1mrbr00s8b1bnz2yh2nqk411qdhs6kncs6scalixjb5p

versus the master _cran.r-project.org_ mirror

> nix-prefetch-url http://cran.r-project.org/src/contrib/maps_2.3-11.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
> /home/nixbld/var/nix/profiles/default/bin/nix-prefetch-url: download of ‘http://cran.r-project.org/src/contrib/maps_2.3-11.tar.gz’ failed
