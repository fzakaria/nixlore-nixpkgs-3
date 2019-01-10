From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Thu, 10 Jan 2019 16:06:17 +0000
Message-ID: <53758.c453150785@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453150785
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python binidngs of `mate-menus` aren't getting built. I'm comparing the Nix derivation to the Debian package, the main difference seems to be that Debian does `NOCONFIGURE=1 ./autogen.sh` in what would be our `preConfigure` phase. But I get errors about missing `m4` macros when I do this, even though they are there.
