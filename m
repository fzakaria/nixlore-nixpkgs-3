From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.Tk is broken
Date: Tue, 06 Dec 2016 11:30:43 +0000
Message-ID: <20932.c265127459@nixpkgs.nixlore.dev>
In-Reply-To: <20932@nixpkgs.nixlore.dev>
References: <20932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20932#issuecomment-265127459
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I first tried just updating the version, but as you also noticed it wouldn't build. In the build output it wrote
```
…
Cannot find X include files via /nix/store/gfcb8hxx1gadqilrjjb5wbkc4h7hbfx2-libX11-1.6.4/include
Cannot find X include files anywhere.
…
```
however, and this certainly makes multiple-outputs a prime suspect. So I did
```
$ nix-shell -A perlPackages.Tk
$ unpackPhase
…
$ cd Tk-804.033/
$ ag X11LIB
INSTALL
59:perl Makefile.PL X11INC=/usr/local/share/X11R5/include X11LIB=/usr/local/arch/X11R5/lib

myConfig
330:  if (defined $X11LIB)
332:      $xlib = &lX11(1,$X11LIB)
```
and modified `makeMakerFlags` to also have `X11INC` with the include path in the `dev` output. Note the `X11LIB` one is still there.

After that I wasted some time trying to get Tk to use the system libjpeg but gave up on that after a while :-)
