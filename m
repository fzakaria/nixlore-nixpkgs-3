From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 16:54:09 +0000
Message-ID: <17902.c242789799@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242789799
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are plans on including `curses` with `python` but this hasn't happened yet. Anyway, you're using `python35` which isn't stripped of `curses`.

The problem is that it wants to link against `ncurses`. Obviously it cannot find it since it wasn't added as `buildInput`. Therefore, how about adding `ncurses` to `buildInputs` of `pygobject3`?
