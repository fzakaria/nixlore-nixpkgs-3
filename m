From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: splitString illogical behaviour
Date: Fri, 10 Mar 2017 00:40:10 +0000
Message-ID: <23681.c285535080@nixpkgs.nixlore.dev>
In-Reply-To: <23681@nixpkgs.nixlore.dev>
References: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-285535080
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell "split" package does the first one:
```
$ nix-shell -p 'haskellPackages.ghcWithPackages (hs: [hs.split])' --run ghci
λ import Data.List.Split
λ splitOn ":" ":a:"
["","a",""]
```
So does Python:
```
$ python
>>> ':a:'.split(':')
['', 'a', '']
```

and JavaScript:
```
> ":a:".split(":")
Array [ "", "a", "" ]
```
