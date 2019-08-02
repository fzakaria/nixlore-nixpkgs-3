From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: use qt5's mkDerivation
Date: Fri, 02 Aug 2019 21:07:37 +0000
Message-ID: <65785.r270396218@nixpkgs.nixlore.dev>
In-Reply-To: <65785@nixpkgs.nixlore.dev>
References: <65785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65785#pullrequestreview-270396218
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This program is already using a wrapper in `postInstall`

```
wrapProgram $out/bin/shotcut --prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1 --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ jack1 SDL2 ]} --prefix PATH : ${mlt}/bin
```

That will produce multiple wrappers which isn't desirable.

We can fix this by using `qtWrapperArgs`.
See the qt manual on this 
* https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt
