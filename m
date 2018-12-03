From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 21:34:08 +0000
Message-ID: <51297.c443878711@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443878711
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I find odd is that from what I can tell nothing in `hunspell` seem to actually depend on `libtinfo`? Indeed, I've thrown `pruneLibtoolFiles` onto `hunspell` and everything still built but I don't really know enough about `hunspell` / `ncurses` to be certain that is a proper fix as there was probably a reason `libtinfo` is referenced.
While some sort of fix is needed for `hunspell` annoyingly `mythes` doesn't actually reference `hunspell` in any of its outputs, it seems it's only needed to built some sort of example executable which is not distributed as a part of the package :/.
