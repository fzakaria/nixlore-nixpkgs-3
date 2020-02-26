From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: use qt5's mkDerivation
Date: Wed, 26 Feb 2020 01:24:40 +0000
Message-ID: <80982.c591186751@nixpkgs.nixlore.dev>
In-Reply-To: <80982@nixpkgs.nixlore.dev>
References: <80982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80982#issuecomment-591186751
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was looking through the git history, and I noticed that I already had this fixed on master and in 19.09 for seafile-client in https://github.com/NixOS/nixpkgs/pull/67270. I tried backporting the change to 19.09 and got very confused :rofl: This explains why this regressed https://github.com/NixOS/nixpkgs/issues/80976#issuecomment-590574279. Apparently the changes got reverted in 20.03 and master from https://github.com/NixOS/nixpkgs/commit/94e35fba8e1c888f03754f458006c5233a584414. @Infinisil Please be sure to use the qt version of the deriver in qt apps.


Backported to 20.03 in:
7e9bdd9743e1abf0155ac3e4196f312fea8412bd
d343ab805d9f6a78b213e32193e8d978cac221a9
309dee986c4a07768740ad1823bf0565e97ad05f
2424e5ff16e49d714967800522ce7bc51d66c436

Backported to 19.09 in:
❌️ https://github.com/NixOS/nixpkgs/pull/80982/commits/43bb5bffda01e7a6e7c18d24f755b729b43b957a
edaeeb2db671da1dfcc38979a242a101249c8d02
d8ef510fad9d4437f7cc57486216005a413689ee
7213a447173a6351398b7af20dc38f4216e309e2
