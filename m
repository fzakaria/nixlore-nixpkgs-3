From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Mon, 24 Dec 2018 18:11:35 +0000
Message-ID: <51049.c449760670@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-449760670
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just examine the result of the derivation you'll notice that things in `$out/lib` appear to be in the wrong locations. So that'll definitely make it not work.

There's probably something wrong with [DistUtilsExtra.auto.setup](https://github.com/Ulauncher/Ulauncher/blob/e3a49193749c5a2a7039e84d567d72bad7462dfb/setup.py#L193) and I don't think `distutils_extra` is maintained. So perhaps we can just change the build system if it's easy?

Maybe do what [`gnome-music`](https://gitlab.gnome.org/GNOME/gnome-music/blob/master/meson.build) is doing.
