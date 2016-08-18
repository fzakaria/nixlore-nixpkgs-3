From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wine: re-enable winewow
Date: Thu, 18 Aug 2016 18:28:15 +0000
Message-ID: <17783.c240812959@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783#issuecomment-240812959
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Great :)

Also, regarding the second commit:

32bit wineStaging:

```
[user@localhost:/nix/store/j3i824alnsxwxn48i80l251irxdirspx-wine-1.9.14-staging]$ du -c --block-size=M
1M  ./share/man/pl.UTF-8/man1
1M  ./share/man/pl.UTF-8
1M  ./share/man/fr.UTF-8/man1
1M  ./share/man/fr.UTF-8
1M  ./share/man/de.UTF-8/man1
1M  ./share/man/de.UTF-8
1M  ./share/man/man1
1M  ./share/man
1M  ./share/wine/gecko
1M  ./share/wine/mono
6M  ./share/wine/fonts
6M  ./share/wine
1M  ./share/applications
6M  ./share
9M  ./bin
1M  ./include/wine/msvcrt/sys
1M  ./include/wine/msvcrt
1M  ./include/wine/windows/ddk
32M ./include/wine/windows
32M ./include/wine
32M ./include
18M ./lib/wine/fakedlls
328M    ./lib/wine
329M    ./lib
376M    .
376M    total
```

wine-wow (32&64bit) wineStaging:

```
[user@localhost:/nix/store/bn95w3965kb9gdpmlap01n5kbaiv0pyi-wine-wow-1.9.14-staging]$ du -c --block-size=M
1M  ./share/man/pl.UTF-8/man1
1M  ./share/man/pl.UTF-8
1M  ./share/man/fr.UTF-8/man1
1M  ./share/man/fr.UTF-8
1M  ./share/man/de.UTF-8/man1
1M  ./share/man/de.UTF-8
1M  ./share/man/man1
1M  ./share/man
1M  ./share/wine/gecko
1M  ./share/wine/mono
6M  ./share/wine/fonts
6M  ./share/wine
1M  ./share/applications
6M  ./share
10M ./bin
1M  ./include/wine/msvcrt/sys
1M  ./include/wine/msvcrt
1M  ./include/wine/windows/ddk
32M ./include/wine/windows
32M ./include/wine
32M ./include
18M ./lib/wine/fakedlls
330M    ./lib/wine
332M    ./lib
18M ./lib64/wine/fakedlls
387M    ./lib64/wine
389M    ./lib64
768M    .
768M    total
```

Bear in mind there are probably other packages getting pulled along.
