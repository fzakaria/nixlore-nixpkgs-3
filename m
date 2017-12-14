From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: TeX Live package xdvi-22.87.03 is missing hash!
Date: Thu, 14 Dec 2017 19:01:09 +0000
Message-ID: <32661.c351804524@nixpkgs.nixlore.dev>
In-Reply-To: <32661@nixpkgs.nixlore.dev>
References: <32661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32661#issuecomment-351804524
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I estimated some closure sizes of the ```scheme-basic``` (using ```du -sch $(nix-store -qR $(nix-build '<nixpkgs>' -A texlive.combined.scheme-basic))```).

With luatex, metafont and xdvi: 275M
With metafont and xdvi, but without luatex: 263M
Without luatex, metafont and xdvi: 187M

I guess luatex was moved not because of its size, but for some other reason (maybe it is not useful without the rest of ```collection-luatex```)
```scheme-small``` without luatex, metafont and xdvi: 379M
```scheme-medium``` without luatex, metafont and xdvi: 1.5G
