From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Sat, 01 Dec 2018 00:20:42 +0000
Message-ID: <51297.c443379237@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443379237
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the same failure enchant was hit by https://github.com/NixOS/nixpkgs/pull/50876#issuecomment-440637356. Reverting the hunspell upgrade, #50736, fixes this build too.

I looked closer into it an found the upstream commit that breaks us: [Prefer tinfo over ncurses in the readline check](https://github.com/hunspell/hunspell/pull/567/commits/37ed3a88ac018f43b1db3f536b7e0a0f2199cd72). Reverting the patch fixed the mythes build.

cc hunspell maintainer @Fuuzetsu  

Edit: worth noting that `libreoffice` depends on `mythes`
