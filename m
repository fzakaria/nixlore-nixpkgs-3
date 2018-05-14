From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unibilium can't find ncurses terminfo dir
Date: Mon, 14 May 2018 13:27:37 +0000
Message-ID: <40404.c388815948@nixpkgs.nixlore.dev>
In-Reply-To: <40404@nixpkgs.nixlore.dev>
References: <40404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40404#issuecomment-388815948
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, this may be a good time to split the terminfo database in a separate ncurses output. A `terminfo` output would be consistent with urxvt. Now unibilium would only depend on the terminfo database at runtime, and not other ncurses files.

@teto I think the issue was that ncurses does not accept /etc/terminfo as --with-terminfo-dirs or --with-default-terminfo-dir because it tries to install its files there, or some other issue. You are much welcome to investigate this further, an I would gladly review your patches.

You need to be _very_ careful about hard-coded defaults, because you need to support various non-nixos platforms where they may not exist. 
In this case, it is safer to make ncurses depend on a known set of self-provided terminfo files than to take chances finding none in /etc/terminfo. Plus, there is nearly no terminfo files that are outside of the default terminfo database. The only know use-case for this is urxvt.
