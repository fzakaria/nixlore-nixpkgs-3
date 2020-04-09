From: "snglth" <snglth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremc: init at 0.9.1
Date: Thu, 09 Apr 2020 10:14:06 +0000
Message-ID: <84718.c611448719@nixpkgs.nixlore.dev>
In-Reply-To: <84718@nixpkgs.nixlore.dev>
References: <84718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84718#issuecomment-611448719
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [x]  checked license
>       The derivation says `gpl3Plus`, the project has GPL3 in `COPYING`, however the tremc file specifies ` version 3 of the License, or (at your option) any later version.`
So, what license should we specify?
>     * [x]  ran the binary, I get:
>
>
> ```
> Traceback (most recent call last):
>   File "/nix/store/7s3dakw4mxb96q2zfhvflnai92d9axz5-tremc-0.9.1/bin/.tremc-wrapped", line 3712, in <module>
>     Interface()
>   File "/nix/store/7s3dakw4mxb96q2zfhvflnai92d9axz5-tremc-0.9.1/bin/.tremc-wrapped", line 986, in __init__
>     self.run()
>   File "/nix/store/7s3dakw4mxb96q2zfhvflnai92d9axz5-tremc-0.9.1/bin/.tremc-wrapped", line 1080, in run
>     self.draw_stats()
>   File "/nix/store/7s3dakw4mxb96q2zfhvflnai92d9axz5-tremc-0.9.1/bin/.tremc-wrapped", line 2616, in draw_stats
>     self.draw_global_rates()
>   File "/nix/store/7s3dakw4mxb96q2zfhvflnai92d9axz5-tremc-0.9.1/bin/.tremc-wrapped", line 2695, in draw_global_rates
>     self.screen.addch(curses.ACS_UARROW, curses.A_REVERSE)
> _curses.error: addch() returned ERR
> ```
>
> when trying to run against a locally started transmission daemon

Hmm, it looks like an issue with ncurses struggling with your terminal emulator. I've tested it  in Alacritty and a bare linux tty.
