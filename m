From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unibilium can't find ncurses terminfo dir
Date: Sat, 12 May 2018 15:24:15 +0000
Message-ID: <40404.c388562440@nixpkgs.nixlore.dev>
In-Reply-To: <40404@nixpkgs.nixlore.dev>
References: <40404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40404#issuecomment-388562440
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have some custom terminfo files? Otherwise the hardcoded /nix/store/...-ncurses-.../share/terminfo should be fine.

This is definitely an issue in unibilium, though. It needs ```ncurses``` as a build input to hardcode TERMINFO_DIRS correctly.
