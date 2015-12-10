From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Thu, 10 Dec 2015 15:28:14 +0000
Message-ID: <11584.c163658664@nixpkgs.nixlore.dev>
In-Reply-To: <11584@nixpkgs.nixlore.dev>
References: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584#issuecomment-163658664
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does seem odd.  Presuming you've found that 

``` sh
curl http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz
```

gives you a webpage instead of a 401 error?  I really don't understand then.  From what I can tell of the code it should do the following in order and stop on the first success

1- try every _$url_ in the mirror list in the order of the mirror list with _$url/src/contrib/maps_2.3-11.tar.gz_
2- try every _$url_ in the mirror list in the order of the mirror list with _$url/src/contrib/00Archive/maps/maps_2.3-11.tar.gz_

and this shouldn't work as when it tries _http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz_ it will think it succeeded because it gets the webpage instead of a 401.  The build when the fail as the webpage won't match the hash.

What did you log say for the fetch?  Mine looked like so

> trying http://cran.r-project.org/src/contrib/maps_2.3-11.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404 Not Found
> ...
> trying http://cran.stat.unipd.it/src/contrib/maps_2.3-11.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> 100   837  100   837    0     0   3772      0 --:--:-- --:--:-- --:--:--  3839

Cheers!  -Tyson
