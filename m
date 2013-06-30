From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Sun, 30 Jun 2013 16:53:54 +0000
Message-ID: <687.c20250328@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20250328
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After linking fglrx_dri.so:

Report for kernel 3.2:
glxinfo: https://gist.github.com/anonymous/5895892
x-0.log: https://gist.github.com/anonymous/5895905
dmesg: https://gist.github.com/anonymous/5895912

xonotic-sdl actualy runs now
xrandr output (same as before):

``` bash
$ xrandr --output LVDS --mode 1366x768 --pos 0x0 --output CRT1 --mode 1920x1080 --pos 1366x0
xrandr: screen cannot be larger than 1920x1920 (desired size 3286x1080)
```

I did this a long time ago:

```
virtualScreen = { x = 3286; y = 1080; };
```

Other kernels (well... tested only with 3.4 and 3.8) [have this result](http://matejc.scriptores.com/Members/matejc/public/2013-06-28-233045.jpg/image_view_fullscreen)
