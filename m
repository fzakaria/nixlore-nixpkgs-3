From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Sun, 30 Aug 2020 09:55:28 +0000
Message-ID: <75160.c683400304@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-683400304
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, with #91777 and #95907 applications using pango should be able to load bitmap fonts without more user intervations.

The only problem left is the convertion of  the `xorg` fonts but I give up on it: the current tools (fontforge, fonttosfnt) can't reliably handle most fonts and proportional bitmap fonts at all. I'll soon open a PR to convert the type1 vector fonts (`xorg.font*type1`) and post the expression I used to test, in case anyone else wants to try it.
