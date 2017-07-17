From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Mon, 17 Jul 2017 18:07:55 +0000
Message-ID: <24577.c315834759@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-315834759
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Do you know about any peculiarities regarding the qtsvg module that makes it insufficient to have applications simply _link_ against it? ```readelf -a ./result/bin/gqrx | grep NEEDED``` lists libQt5svg, but still it doesn't find/use the library properly unless I install qtsvg into my environment: ```nix-env -iA qt5.qtsvg```.

Upstream says this module is special (a plugin) and that it needs to be installed systemwide. (Not sure if upstream is familiar with NixOS/nixpkgs, but installing the library into my user profile does fix the issue -- of missing icons in the menu bar.)

You can see my discussion with upstream here: https://github.com/csete/gqrx/issues/529.

Looking in nixpkgs, I find little indication that qtsvg is "special". All packages I see simply add it to buildInputs and that's that. However, one desktop environment, lumina, adds qtsvg to environment.systemPackages. That's a small hint that applications don't work without it. However, that implies that none of the current applications in nixpkgs using qtsvg work, unless _also_ installing qtsvg.

Thoughts?
