From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: configureFlags needed for compiling Haskell readline on Mac OS X
Date: Mon, 02 Feb 2015 03:37:26 +0000
Message-ID: <6085.c72402548@nixpkgs.nixlore.dev>
In-Reply-To: <6085@nixpkgs.nixlore.dev>
References: <6085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6085#issuecomment-72402548
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it is not even trying to use `-lreadline` if it can’t find ncurses (or curses or termcap), so those are also needed. And I can’t really figure out how to tell `configure` where to look for them. /CC @peti
