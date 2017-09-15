From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Fri, 15 Sep 2017 03:45:07 +0000
Message-ID: <29355.c329672355@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-329672355
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed transmission-remote-cli crashes when resizing the terminal (making the window smaller):
```
Traceback (most recent call last):
  File "/nix/store/0wzm7bz95r7l2h6sgri06cm8flm1bzzj-transmission-remote-cli-1.7.1/bin/.transmission-remote-cli-wrapped", line 3767, in <module>
    Interface()
  File "/nix/store/0wzm7bz95r7l2h6sgri06cm8flm1bzzj-transmission-remote-cli-1.7.1/bin/.transmission-remote-cli-wrapped", line 1000, in __init__
    self.run()
  File "/nix/store/0wzm7bz95r7l2h6sgri06cm8flm1bzzj-transmission-remote-cli-1.7.1/bin/.transmission-remote-cli-wrapped", line 1107, in run
    self.draw_title_bar()  # show shortcuts and stuff
  File "/nix/store/0wzm7bz95r7l2h6sgri06cm8flm1bzzj-transmission-remote-cli-1.7.1/bin/.transmission-remote-cli-wrapped", line 2761, in draw_title_bar
    self.draw_quick_help()
  File "/nix/store/0wzm7bz95r7l2h6sgri06cm8flm1bzzj-transmission-remote-cli-1.7.1/bin/.transmission-remote-cli-wrapped", line 2792, in draw_quick_help
    self.screen.insstr(0, self.width-len(line), line, curses.A_REVERSE)
_curses.error: insstr() returned ERR

```
