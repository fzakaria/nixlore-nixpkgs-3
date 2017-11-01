From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails to compile readline 6.3 on nixos-unstable
Date: Wed, 01 Nov 2017 06:54:27 +0000
Message-ID: <31022.c341005427@nixpkgs.nixlore.dev>
In-Reply-To: <31022@nixpkgs.nixlore.dev>
References: <31022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31022#issuecomment-341005427
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don t believe this package was ever supposed to work. The crux of the problem is the python Extension to compile C library
https://github.com/ludwigschwardt/python-gnureadline/blob/master/setup.py#L126 which is supposed to build some module with readline/ncurses. I believe the extra_objects indicates files the system should provide:
`extra_objects=['readline/libreadline.a', 'readline/libhistory.a'],`
except nixos has no such static file (nix-locate can t find them).

I am tempted to remove that part from the setup.py and export NIX_LDFLAGS for dynamic version of these files. Dunno how it s usually dealt with in nixos
