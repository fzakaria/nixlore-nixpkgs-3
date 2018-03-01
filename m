From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] German Dictionary for Hunspell
Date: Thu, 01 Mar 2018 13:47:42 +0000
Message-ID: <36155.c369596272@nixpkgs.nixlore.dev>
In-Reply-To: <36155@nixpkgs.nixlore.dev>
References: <36155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36155#issuecomment-369596272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36155&attempt_id=22879130-eb5e-4939-8169-c7f0e1402c4d)

Partial log (click to expand)
```
Capital prefixes will be expanded: Zufriedenheit/UPm
Capital prefixes will be expanded: Zug/SETVpm
Capital prefixes will be expanded: Zuga"nglichkeit/Um
Capital prefixes will be expanded: Zula"ssigkeit/Um
Capital prefixes will be expanded: Zuverla"ssigkeit/PUm
sed -n '$=' < hunspell/de_DE.dic.tmp > hunspell/de_DE.dic
cat myspell/de_all.dic.header | sed "s/AFF_VERSION_REPLACE/`cat VERSION`/;s/LANG_REPLACE/de_DE/;s/Myspell/Hunspell/" >> hunspell/de_DE.dic
sed -f ./bin/dic2iso < hunspell/de_DE.dic.tmp >> hunspell/de_DE.dic
'/nix/store/hk61rs52lgdn8mfn4dfjws0n4xpmica0-hunspell-dict-de-de-j3e-20161207/share/myspell/dicts/de_DE.dic' -> '/nix/store/hk61rs52lgdn8mfn4dfjws0n4xpmica0-hunspell-dict-de-de-j3e-20161207/share/hunspell/de_DE.dic'
'/nix/store/hk61rs52lgdn8mfn4dfjws0n4xpmica0-hunspell-dict-de-de-j3e-20161207/share/myspell/dicts/de_DE.aff' -> '/nix/store/hk61rs52lgdn8mfn4dfjws0n4xpmica0-hunspell-dict-de-de-j3e-20161207/share/hunspell/de_DE.aff'
```
