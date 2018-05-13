From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 19:38:19 +0000
Message-ID: <40430.c388650720@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388650720
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xeji is right, building giac with or without lapack does not make any difference given the number of potential users. So let's leave it as is.
Just for future reference: it happens that lapack is a static library. So the resulting derivation does not depend at runtime on liblapack. With the current 18.03 build of giac, libgiac.so defines a `zgees_` symbol (it has been incorporated by static linking) and with this pr, the symbol is not there anymore, which proves that providing liblapack does technically make a difference.
But as said, probably nobody cares.
