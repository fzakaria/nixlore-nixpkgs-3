From: "lrittel" <lrittel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 7.7 -> 9.1.2
Date: Mon, 13 Aug 2018 10:15:43 +0000
Message-ID: <44951.c412471925@nixpkgs.nixlore.dev>
In-Reply-To: <44951@nixpkgs.nixlore.dev>
References: <44951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44951#issuecomment-412471925
X-GitHub-Login: lrittel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same error when I tried to build eagle with nixpkg from Github like:
```
nix-shell -Inixpkgs=$PATH_TO_NIXPKGS_MASTER -p eagle
```
Using this instead fixed it for me (in the eagle directory):
```
nix-build -E 'with import <nixpkgs> { }; libsForQt5.callPackage ./eagle.nix {}'
```
My guess was that you mix incompatible glibc versions (see #38991): master seems to be at 2.27, stable (on my machines) on 2.26.
This is not an eagle issue and can be worked around by using the packages from stable to build eagle (the `nix-build` command from above).

EDIT: I'll appy the suggestion of @volth later today, so please don't merge this, yet ;) .
