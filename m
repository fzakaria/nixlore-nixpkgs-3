From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cal --color doesn't show any colours
Date: Wed, 20 Jul 2016 22:29:42 +0000
Message-ID: <15616.c234103817@nixpkgs.nixlore.dev>
In-Reply-To: <15616@nixpkgs.nixlore.dev>
References: <15616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15616#issuecomment-234103817
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think colors don't work with all of [_utils-linux_](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/util-linux/default.nix). With `TERMINAL_COLORS_DEBUG=all` :

```
$cal --color
9319: termcolors:     CONF: terminal is ready (supports -1 colors)
Colors:
        utilname = 'cal'
        termname = '(null)'
        scheme file = '(null)'
        mode = auto
        has_colors = 1
        disabled = 0
        configured = 0
        cs configured = 0

        score disable = 0
        score enable = 0
        score scheme = 0


      July 2016     
Su Mo Tu We Th Fr Sa
                1  2 
 3  4  5  6  7  8  9 
10 11 12 13 14 15 16 
17 18 19 20 21 22 23 
24 25 26 27 28 29 30 
31
```

_hexdump_ doesn't output colors as well from what I can tell.

Also tried following `man terminal-colors.d` with `environment.etc."terminal-colors.d/enable".text = '''';` and `environment.etc."terminal-colors.d/cal.enable".text = '''';` in _configuration.nix_ but nothing.

Weird.

2016-08-09: Just noticed ncurses is still in 5.9 instead of 6 where 256 color was added... This might be it.
