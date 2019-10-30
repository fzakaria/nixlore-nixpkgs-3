From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tmux Copy/Paste/Scroll in Darwin
Date: Wed, 30 Oct 2019 13:30:53 +0000
Message-ID: <71810.c547903578@nixpkgs.nixlore.dev>
In-Reply-To: <71810@nixpkgs.nixlore.dev>
References: <71810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71810#issuecomment-547903578
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just now opened tmux in Alacritty (installed from Nix a few weeks ago), manually ran `set -g mouse on` and was able to scroll my shell history with the trackpad in bash and select text.  I have no `alacritty.yml` at the moment, since I just switched from using it normally.  I have tmux next-3.1 from [this override](https://github.com/eraserhd/dotfiles/blob/develop/dogfood/default.nix#L38-L41).

When I was using Alacritty day-to-day (up to about a week ago), I occasionally needed to copy from the terminal.  If the application in the tmux window "wanted" the mouse, Alacritty wouldn't let me select text with the trackpad.  This is Alacritty's copy mode, not tmux's.  (I use tmux copy mode from the keyboard normally.)

I don't have yank installed.  My tmux config is [here](https://github.com/eraserhd/dotfiles/blob/develop/tmux/default.nix).

My $TERM in Alacritty (the one tmux sees) is `xterm-256color`.
My $TERM inside tmux is `tmux-256color`, but is patched and manually installed for palette colors from the `install.sh` and tic files [here](https://github.com/eraserhd/dotfiles/tree/develop/tmux), though I _think_ this script is broken because the two versions of ncurses on my system compete in weird ways that I might have sorted out manually.

I hope this helps.
