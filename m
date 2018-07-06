From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver memory leak
Date: Fri, 06 Jul 2018 19:34:23 +0000
Message-ID: <26567.c403127223@nixpkgs.nixlore.dev>
In-Reply-To: <26567@nixpkgs.nixlore.dev>
References: <26567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26567#issuecomment-403127223
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have xorg seemingly leaking memory over time.

> There are cases where the X server has no leak, but the clients create a leak due to bad usage of the X server.

@0xABAB Shouldn't that show up in `xrestop`?
```
xrestop - Display: localhost:0
          Monitoring 24 clients. XErrors: 0
          Pixmaps:   43445K total, Other:      88K total, All:   43533K total

res-base Wins  GCs Fnts Pxms Misc   Pxm mem  Other   Total   PID Identifier    
2a00000     3   68    0    5  137    31796K      4K  31801K   ?   <unknown>
0c00000     9   26    0    3   10     4440K      1K   4441K 24831 trayer
0400000     0    2    0    2    7     4342K    216B   4343K   ?   <unknown>
2000000    12   14    1    4   73     2475K      3K   2478K  6475 -emacs-wrapped
1c00000    14   30    1   14   51      389K      3K    392K 27005 Pidgin
1600000     3    5    9    1   32      628B      9K     10K 26670
1400000     3    5    6    1   36      320B      7K      7K 25605 urxvt
1800000     3    5    6    1   35      328B      7K      7K 26684
0e00000     1    1    0    0  307        0B      7K      7K   ?   LG3D
1000000     1    1    7    0    1        0B      7K      7K 24873 xmobar
1a00000     3    5    5    1   24      316B      5K      6K 26698
0000000     1    0    2    0  171        0B      6K      6K   ?   <unknown>
2600000     9    4    1    0  198        9B      5K      5K 25753 google-chrome-beta
1e00000     3    5    5    0    8        0B      5K      5K 27658
0a00000     2    1    3    0   84        0B      5K      5K   ?   screensaver
2400000     3    5    3    0    8        0B      3K      3K 14428 urxvt
2200000     3    5    3    0    8        0B      3K      3K 14409 urxvt
2800000     5    2    1    0   33        0B      1K      1K   ?   Chromium clipboard
1200000     0    1    0    0    2        0B     72B     72B   ?   <unknown>
2e00000     1    1    0    0    0        0B     48B     48B   ?   xrestop
2c00000     1    1    0    0    0        0B     48B     48B   ?   <unknown>
0600000     1    1    0    0    0        0B     48B     48B   ?   <unknown>
0800000     0    1    0    0    0        0B     24B     24B   ?   <unknown>
0200000     0    1    0    0    0        0B     24B     24B   ?   <unknown>
```
That's less than 44MB though, while top shows nearly 8 GB.
```
top - 14:27:51 up 64 days,  3:24,  2 users,  load average: 0.48, 0.61, 0.78
Tasks: 367 total,   1 running, 366 sleeping,   0 stopped,   0 zombie
%Cpu(s):  1.3 us,  0.7 sy,  0.0 ni, 98.0 id,  0.0 wa,  0.0 hi,  0.0 si,  0.0 st
MiB Mem :  32064.0 total,   8109.0 free,  22516.3 used,   1438.7 buff/cache
MiB Swap:      0.0 total,      0.0 free,      0.0 used.   8562.1 avail Mem 

  PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND          
23615 root      20   0 8685812   7.8g  51624 S   2.7  24.8 678:33.18 X                
 7524 aij       20   0   13.9g   4.4g  22668 S   1.0  14.1  15:04.13 java             
27646 aij       20   0   13.9g 720656  45904 S   1.0   2.2   0:30.03 java             
31664 aij       20   0 1468252 539008  69680 S   1.0   1.6  44:45.69 chrome           
 5537 aij       20   0 3369348 462884  58644 S   0.0   1.4   8:36.79 chrome           
25753 aij       20   0 1543684 328716 103200 S   5.0   1.0 790:56.47 chrome           
27208 aij       20   0 1579520 299268  57092 S   0.0   0.9  12:52.44 chrome           
 8629 aij       20   0 1459332 278516  15632 S   0.0   0.8   0:20.82 node             
 8831 aij       20   0   26.3g 250492  37684 S   0.0   0.8   0:02.71 flow             
19106 aij       20   0 1255768 214776  75000 S   0.7   0.7  20:31.84 chrome           
  301 aij       20   0 1172452 213620  61452 S   0.0   0.7   2:35.13 chrome           
25910 aij       20   0  845888 199212  65788 S   1.3   0.6  60:35.91 chrome           
10009 aij       20   0 1144500 169556  58840 S   0.3   0.5   2:06.98 chrome           
```
Don't know if it's related, but I am also using `xmonad` and `xmobar`, though without `xcompmgr`, and I also have Intel HD Graphics:

    00:02.0 VGA compatible controller: Intel Corporation HD Graphics 630 (rev 04)
